public import Mem0_Types

extension Mem0.Path.V1.Entities {
    public struct Item: Sendable {
        let contract: Mem0Contracts.API
        let entityType: String
        let entityId: Int64
    }
}

extension Mem0.Path.V1.Entities.Item {
    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Reply.Delete { try await self.contract.v1.entities.delete(entityType: self.entityType, entityId: self.entityId) }
}
