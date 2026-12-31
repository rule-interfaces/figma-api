import Byte
import Figma
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Figma.Failure Tests` {}

extension `Figma.Failure Tests` {
    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Figma.Failure.refused(.forbidden, reason: "Invalid token")
        var response = HTTP.Router.Response(status: .ok)
        try Figma.Failure.refusal.serialize(failure, into: &response)

        #expect(try Figma.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Figma.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Figma.Failure.unreadable) {
            _ = try await Figma.Path(api).v1.me.get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Figma.Failure.unreachable) {
                _ = try await Figma.Path(Figma.API(over: network)).v1.me.get()
            }
        }
    #endif
}
