public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Stats: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public var stats: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Stats { .init(contract: contract, orgId: orgId, projectId: projectId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Stats {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.stats.get(orgId: self.orgId, projectId: self.projectId)
    }
}
