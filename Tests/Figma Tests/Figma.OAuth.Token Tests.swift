import Figma
import Testing

@Suite struct `Figma.OAuth.Token Tests` {}

extension `Figma.OAuth.Token Tests` {
    @Test
    func `a token made from text is written as that text`() {
        let text = Swift::String(repeating: "t", count: 8)
        let token = Figma.OAuth.Token(text)

        #expect(token.description == "tttttttt")
        #expect(token.rawValue == "tttttttt")
    }
}
