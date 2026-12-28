import Byte
import Figma
import Figma_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Figma.API Tests` {}

extension `Figma.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Figma.Path {
        Figma.Path(
            Figma.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static let box = #"{"x":0,"y":0,"width":10,"height":10}"#

    static let shape = #""blendMode":"PASS_THROUGH","absoluteBoundingBox":\#(box),"absoluteRenderBounds":null,"effects":[],"fills":[],"scrollBehavior":"SCROLLS""#

    static let text =
        #"{"id":"3:1","name":"Title","type":"TEXT",\#(shape),"characters":"Hello","style":{},"characterStyleOverrides":[],"styleOverrideTable":{},"lineTypes":["NONE"],"lineIndentations":[0]}"#

    static let frame = #"{"id":"2:1","name":"Card","type":"FRAME",\#(shape),"clipsContent":true,"children":[\#(text),{"id":"4:1","type":"HOLOGRAM"}]}"#

    static let document =
        #"{"id":"0:0","name":"Document","type":"DOCUMENT","scrollBehavior":"SCROLLS","children":[{"id":"1:1","name":"Page","type":"CANVAS","scrollBehavior":"SCROLLS","backgroundColor":{"r":1,"g":1,"b":1,"a":1},"flowStartingPoints":[],"prototypeStartNodeID":null,"prototypeDevice":{"type":"NONE","rotation":"NONE"},"children":[\#(frame)]}]}"#

    @Test
    func `a file's tree of nodes of many kinds is read, a kind unknown to the description included`() async throws {
        let body =
            #"{"name":"Design","role":"owner","lastModified":"2026-12-01T10:00:00Z","editorType":"figma","version":"1","thumbnailUrl":"https://example.com/t.png","document":\#(Self.document),"components":{},"componentSets":{},"schemaVersion":0,"styles":{}}"#
        let file = try await Self.answering(.ok, body).v1.file("abc").get()

        let page = try #require(file.document.children.first)
        #expect(page.name == "Page")
        guard case .frameNode(let frame) = try #require(page.children.first) else {
            Issue.record("the frame is read as another kind of node")
            return
        }
        #expect(frame.children.count == 2)
        guard case .textNode(let text) = try #require(frame.children.first), case .other(let unknown) = try #require(frame.children.last) else {
            Issue.record("the children are not told apart")
            return
        }
        #expect(text.characters == "Hello")
        #expect(try Self.members(unknown)["type"] == Self.json(#""HOLOGRAM""#))
    }

    @Test
    func `the example of an invitation reply is read and written back`() throws {
        let example =
            #"{"invites":[{"email":"alex@example.com","role":"editor"}],"errors":[{"email":"sam@example.com","error":"Unable to invite this email address."}]}"#
        let reply = try FigmaContracts.API.V1.Teams.Reply.Invite.coder.parse(json: Self.json(example))

        #expect(reply.invites.map(\.role) == [.editor])
        #expect(reply.errors.first?.error == "Unable to invite this email address.")
        #expect(try Self.members(FigmaContracts.API.V1.Teams.Reply.Invite.coder.json(reply)) == Self.members(Self.json(example)))
    }

    @Test(arguments: [
        #"{"status":403,"err":"Invalid token"}"#,
        #"{"status":403,"error":true,"message":"Invalid token"}"#,
    ])
    func `both shapes of a refusal give its status and reason`(body: Swift.String) async throws {
        let figma = Self.answering(.forbidden, body)
        await #expect(throws: Figma.Failure.refused(.forbidden, reason: "Invalid token")) {
            _ = try await figma.v1.me.get()
        }
    }

    @Test
    func `a comment's place with a size is told from a point`() throws {
        let region = try Figma.Comment.ClientMeta.coder.parse(json: Self.json(#"{"x":1,"y":2,"region_height":3,"region_width":4}"#))
        let point = try Figma.Comment.ClientMeta.coder.parse(json: Self.json(#"{"x":1,"y":2}"#))

        guard case .region = region, case .vector = point else {
            Issue.record("the two places are not told apart")
            return
        }
    }
}
