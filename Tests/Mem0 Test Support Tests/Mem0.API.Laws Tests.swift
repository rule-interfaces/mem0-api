import Mem0
import Mem0_Test_Support
import Testing

@Suite struct `Mem0.API.Laws Tests` {}

extension `Mem0.API.Laws Tests` {
    @Test
    func `a call type is named and called through the public import`() throws {
        let call: Mem0.API.Call = .v1(.ping(.get(.init())))

        #expect(try Mem0.API.router.request(for: call).target.reference == "/v1/ping/")
        #expect(try Mem0.API.Laws.reads(call))
    }
}
