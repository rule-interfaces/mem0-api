#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Mem0
    import Mem0_HTTP_Client
    import Testing

    extension Allocations {
        // CEILING: The HTTP client with the origin and the fields is a chain of closures over the transport.
        // It keeps the origins it answers for and the client as it was, for an address of another host.
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let token: Mem0.Token = "secret"
            Self.record("Mem0.client(token:over:)", expected: 16) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mem0.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
