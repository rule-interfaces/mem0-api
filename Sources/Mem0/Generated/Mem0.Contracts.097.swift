public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org {
    public struct Projects: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org {
    public var projects: Mem0.Path.Api.V1.Orgs.Org.Projects { .init(contract: contract, orgId: orgId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Projects {
    public func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.List] {
        try await self.contract.api.v1.orgs.organizations.projects.list(orgId: self.orgId)
    }

    public func create(name: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Create {
        try await self.contract.api.v1.orgs.organizations.projects.create(orgId: self.orgId, Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Create(name: name))
    }
}
