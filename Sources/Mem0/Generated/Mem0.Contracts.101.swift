public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Config: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public var config: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Config { .init(contract: contract, orgId: orgId, projectId: projectId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Config {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.config.get(orgId: self.orgId, projectId: self.projectId)
    }

    public func update(
        reflectionEnabled: Bool? = nil,
        reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.ReflectionMode? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update {
        try await self.contract.api.v1.orgs.organizations.projects.dream.config.update(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update(reflectionEnabled: reflectionEnabled, reflectionMode: reflectionMode)
        )
    }
}
