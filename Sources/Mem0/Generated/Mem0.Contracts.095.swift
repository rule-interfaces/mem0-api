public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs {
    public struct Org: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
    }
}

extension Mem0.Path.Api.V1.Orgs {
    public func org(_ orgId: String) -> Mem0.Path.Api.V1.Orgs.Org { .init(contract: contract, orgId: orgId) }
}

extension Mem0.Path.Api.V1.Orgs.Org {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get { try await self.contract.api.v1.orgs.organizations.get(orgId: self.orgId) }

    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Delete { try await self.contract.api.v1.orgs.organizations.delete(orgId: self.orgId) }
}
