public import Mem0_Types

extension Mem0.Path {
    public struct Api: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path {
    public var api: Mem0.Path.Api { .init(contract: contract) }
}
