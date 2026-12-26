public import Mem0_Types

extension Mem0.Path {
    public struct V2: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path {
    public var v2: Mem0.Path.V2 { .init(contract: contract) }
}
