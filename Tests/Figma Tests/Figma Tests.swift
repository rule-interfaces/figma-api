#if HTTPClient
    import Figma
    import Figma_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Figma Tests` {}

    extension `Figma Tests` {
        private static func sent(_ keyed: (HTTP.Client) throws -> HTTP.Client) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            let api = Figma.API(over: try keyed(network))
            await #expect(throws: Figma.Failure.refused(.forbidden, reason: nil)) {
                _ = try await Figma.Path(api).v1.file("abc").comments.create(message: "Hello")
            }
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to Figma, with the token`() async throws {
            let request = try await Self.sent { try Figma.client(token: "figd_key", over: $0) }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.figma.com/v1/files/abc/comments")
            #expect(request.headers[Figma.Token.field].map(\.text) == ["figd_key"])
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"message":"Hello"}"#)
        }

        @Test
        func `an OAuth access token is sent as a bearer token`() async throws {
            let request = try await Self.sent { try Figma.client(accessToken: "figu_key", over: $0) }

            #expect(request.headers[.authorization].map(\.text) == ["Bearer figu_key"])
            #expect(request.headers[Figma.Token.field].isEmpty)
        }
    }
#endif
