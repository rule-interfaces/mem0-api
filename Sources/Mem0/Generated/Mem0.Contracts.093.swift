public import Mem0_Types

extension Mem0.Path.Api.V1 {
    public struct Orgs: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1 {
    public var orgs: Mem0.Path.Api.V1.Orgs { .init(contract: contract) }
}
