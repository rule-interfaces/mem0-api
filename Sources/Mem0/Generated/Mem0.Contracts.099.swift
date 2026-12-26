public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public struct Members: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public var members: Mem0.Path.Api.V1.Orgs.Org.Project.Members { .init(contract: contract, orgId: orgId, projectId: projectId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Members {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.members.get(orgId: self.orgId, projectId: self.projectId)
    }

    public func create(email: String, role: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Create {
        try await self.contract.api.v1.orgs.organizations.projects.members.create(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Create(email: email, role: role)
        )
    }

    public func replace(email: String, role: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Replace {
        try await self.contract.api.v1.orgs.organizations.projects.members.replace(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Replace(email: email, role: role)
        )
    }

    public func delete(email: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Delete {
        try await self.contract.api.v1.orgs.organizations.projects.members.delete(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.DeleteQuery(email: email)
        )
    }
}
