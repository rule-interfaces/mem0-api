public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Entities: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Entities {
    public var filters: Mem0.Path.V1.Entities.Filters { .init(contract: contract) }

    public func callAsFunction(_ entityType: String, _ entityId: Int64) -> Mem0.Path.V1.Entities.Item { .init(contract: contract, entityType: entityType, entityId: entityId) }

    public func get(orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Reply.Get {
        try await self.contract.v1.entities.get(Mem0Contracts.API.V1.Entities.Request.GetQuery(orgId: orgId, projectId: projectId))
    }
}
