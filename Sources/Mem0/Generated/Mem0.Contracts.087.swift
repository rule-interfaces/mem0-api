public import Mem0_Types

extension Mem0.Path {
    public struct V3: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V3 {
    public var memories: Mem0.Path.V3.Memories { .init(contract: contract) }
}
