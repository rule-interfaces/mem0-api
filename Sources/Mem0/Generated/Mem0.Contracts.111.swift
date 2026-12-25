public import Mem0_Types

extension Mem0.Path.Api.V1 {
    public struct Webhooks: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1.Webhooks {
    public var projects: Mem0.Path.Api.V1.Webhooks.Projects { .init(contract: contract) }

    public func project(_ projectId: String) -> Mem0.Path.Api.V1.Webhooks.Project { .init(contract: contract, projectId: projectId) }
}
