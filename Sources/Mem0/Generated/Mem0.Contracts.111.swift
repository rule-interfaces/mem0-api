public import Mem0_Types

extension Mem0.Path.Api.V1 {
    public struct Webhooks: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1 {
    public var webhooks: Mem0.Path.Api.V1.Webhooks { .init(contract: contract) }
}
