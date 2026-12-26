public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs {
    public struct Organizations: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1.Orgs {
    public var organizations: Mem0.Path.Api.V1.Orgs.Organizations { .init(contract: contract) }
}

extension Mem0.Path.Api.V1.Orgs.Organizations {
    public func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.List] { try await self.contract.api.v1.orgs.organizations.list() }

    public func create(name: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Create {
        try await self.contract.api.v1.orgs.organizations.create(Mem0Contracts.API.Api.V1.Orgs.Organizations.Request.Create(name: name))
    }
}
