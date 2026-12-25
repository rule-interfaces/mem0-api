public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs {
    public struct Org: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org {
    public var members: Mem0.Path.Api.V1.Orgs.Org.Members { .init(contract: contract, orgId: orgId) }

    public var projects: Mem0.Path.Api.V1.Orgs.Org.Projects { .init(contract: contract, orgId: orgId) }

    public func project(_ projectId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get { try await self.contract.api.v1.orgs.organizations.get(orgId: self.orgId) }

    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Delete { try await self.contract.api.v1.orgs.organizations.delete(orgId: self.orgId) }
}
