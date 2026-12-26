public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run {
    public struct Memories: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
        package let runId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run {
    public var memories: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run.Memories { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run.Memories {
    public func get(limit: Int64? = nil, cursor: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.runs.memories.get(
            orgId: self.orgId,
            projectId: self.projectId,
            runId: self.runId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Request.GetQuery(limit: limit, cursor: cursor)
        )
    }
}
