public import Mem0_Types

extension Mem0.Path.Api.V1 {
    public struct Orgs: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1.Orgs {
    public var organizations: Mem0.Path.Api.V1.Orgs.Organizations { .init(contract: contract) }

    public func org(_ orgId: String) -> Mem0.Path.Api.V1.Orgs.Org { .init(contract: contract, orgId: orgId) }
}
