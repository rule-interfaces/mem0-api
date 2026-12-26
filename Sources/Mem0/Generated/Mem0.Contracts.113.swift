public import Mem0_Types

extension Mem0.Path.Api.V1.Webhooks {
    public struct Project: Sendable {
        package let contract: Mem0Contracts.API
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Webhooks {
    public func project(_ projectId: String) -> Mem0.Path.Api.V1.Webhooks.Project { .init(contract: contract, projectId: projectId) }
}

extension Mem0.Path.Api.V1.Webhooks.Project {
    public func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply.List] { try await self.contract.api.v1.webhooks.projects.list(projectId: self.projectId) }

    public func create(
        name: String,
        url: String,
        eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create.EventTypes],
        isActive: Bool? = nil,
        projectId: String? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply.Create {
        try await self.contract.api.v1.webhooks.projects.create(
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create(name: name, url: url, eventTypes: eventTypes, isActive: isActive, projectId: projectId)
        )
    }
}
