public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Preview: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Preview {
    public func create() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview.Reply.Create {
        try await self.contract.api.v1.orgs.organizations.projects.dream.preview.create(orgId: self.orgId, projectId: self.projectId)
    }
}
