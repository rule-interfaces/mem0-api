public import Mem0_Types

extension Mem0.Path {
    public struct Api: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api {
    public var v1: Mem0.Path.Api.V1 { .init(contract: contract) }
}
