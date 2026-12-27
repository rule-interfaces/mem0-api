import Mem0
import Testing

@Suite struct `Mem0.Token Tests` {}

extension `Mem0.Token Tests` {
    @Test
    func `a token read from text is that text, and describes itself as it`() {
        let text: Swift.String = "secret"
        let token = Mem0.Token(text)

        #expect(token == Mem0.Token(rawValue: text))
        #expect(token.description == text)
    }
}
