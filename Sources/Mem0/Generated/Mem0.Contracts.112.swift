public import Mem0_Types

extension Mem0.Path.Api.V1.Webhooks {
    public struct Projects: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1.Webhooks {
    public var projects: Mem0.Path.Api.V1.Webhooks.Projects { .init(contract: contract) }
}
