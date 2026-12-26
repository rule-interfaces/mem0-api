public import Mem0_Types

extension Mem0.Path {
    public struct V3: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path {
    public var v3: Mem0.Path.V3 { .init(contract: contract) }
}
