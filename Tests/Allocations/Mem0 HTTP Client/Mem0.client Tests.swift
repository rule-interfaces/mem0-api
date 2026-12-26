#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Mem0
    import Mem0_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let token: Mem0.Token = "secret"
            // The client is a value of closures and texts: the origin and each header build theirs once.
            Self.record("Mem0.client(token:over:)", expected: 13) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mem0.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
