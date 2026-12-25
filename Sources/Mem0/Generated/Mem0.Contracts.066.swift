public import Mem0_Types

extension Mem0.Path.V1.Memories {
    public struct Item: Sendable {
        let contract: Mem0Contracts.API
        let entityType: String
        let entityId: String
    }
}

extension Mem0.Path.V1.Memories.Item {
    public func get(page: Int64? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.GetEntityType {
        try await self.contract.v1.memories.get(entityType: self.entityType, entityId: self.entityId, Mem0Contracts.API.V1.Memories.Request.GetEntityTypeQuery(page: page))
    }
}
