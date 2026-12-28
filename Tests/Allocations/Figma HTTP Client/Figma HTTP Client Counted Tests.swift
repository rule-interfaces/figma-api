#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Figma
    import Figma_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Figma.Token = "token"
            Self.record("Figma.client(token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Figma.client(token: token, over: network))
                } catch {}
            }
        }

        @Test
        func `Client with an OAuth access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Figma.OAuth.Token = "token"
            Self.record("Figma.client(accessToken:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Figma.client(accessToken: token, over: network))
                } catch {}
            }
        }
    }
#endif
