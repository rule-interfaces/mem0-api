public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org {
    public struct Members: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org {
    public var members: Mem0.Path.Api.V1.Orgs.Org.Members { .init(contract: contract, orgId: orgId) }
}

extension Mem0.Path.Api.V1.Orgs.Org.Members {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Get { try await self.contract.api.v1.orgs.organizations.members.get(orgId: self.orgId) }

    public func create(email: String, role: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Create {
        try await self.contract.api.v1.orgs.organizations.members.create(orgId: self.orgId, Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Create(email: email, role: role))
    }

    public func replace(email: String, role: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Replace {
        try await self.contract.api.v1.orgs.organizations.members.replace(orgId: self.orgId, Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Replace(email: email, role: role))
    }

    public func delete(email: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Delete {
        try await self.contract.api.v1.orgs.organizations.members.delete(orgId: self.orgId, Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Delete(email: email))
    }
}
