public import Mem0_Types

extension Mem0.Path {
    public struct V1: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path {
    public var v1: Mem0.Path.V1 { .init(contract: contract) }
}
