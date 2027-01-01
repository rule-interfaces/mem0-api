#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Mem0
    import Mem0_HTTP_Client
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Mem0.Token {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Mem0.Token.Test.Integration {
        @Test(.hang)
        func `the client sends to Mem0 with the token, the path, the header and the body`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .accepted, headers: [], content: Array(#"{"job_id":"j","status":"queued"}"#.utf8).map(Byte.init(bitPattern:)))
            }
            let mem0 = Mem0.API(over: try Mem0.client(token: "secret", over: network))

            do {
                _ = try await mem0.v2.profiles.jobs.create(
                    .init(idempotencyKey: "once"),
                    .init(operation: .trigger, entityId: "alice")
                )
            } catch {
                asked.withLock { #expect($0.count == 1) }
            }

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.mem0.ai/v2/profiles/jobs/")
            #expect(request.headers[Mem0.Token.field].first?.text == "Token secret")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "Idempotency-Key")].first?.text == "once")
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"operation":"trigger","entity_type":"user","entity_id":"alice"}"#
            )
        }
    }
#endif
