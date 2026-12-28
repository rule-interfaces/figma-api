import Byte
import Figma
import Figma_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Figma.API.Laws Tests` {}

extension `Figma.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Figma.API.Call = .v1(.files(.comments(.delete(.init(fileKey: "abc", commentId: "7")))))
        let api = Figma.API(sending: { request in
            guard request.target.reference == "/v1/files/abc/comments/7" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"status":200,"error":false}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Figma.API.router.request(for: call).target.reference == "/v1/files/abc/comments/7")
        #expect(try Figma.API.Laws.reads(call))
        #expect(try await Figma.Path(api).v1.file("abc").comment("7").delete().status == 200)
    }
}
