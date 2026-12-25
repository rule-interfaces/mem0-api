public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Stats: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Stats {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.stats.get(orgId: self.orgId, projectId: self.projectId)
    }
}
