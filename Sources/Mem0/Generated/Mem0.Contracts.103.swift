public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Activity: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Activity {
    public func get(limit: Int64? = nil, cursor: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.activity.get(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Request.GetQuery(limit: limit, cursor: cursor)
        )
    }
}
