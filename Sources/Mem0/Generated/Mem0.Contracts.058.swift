public import Mem0_Types

extension Mem0.Path.V1.Entities {
    public struct Item: Sendable {
        package let contract: Mem0Contracts.API
        package let entityType: String
        package let entityId: Int64
    }
}

extension Mem0.Path.V1.Entities {
    public func callAsFunction(_ entityType: String, _ entityId: Int64) -> Mem0.Path.V1.Entities.Item { .init(contract: contract, entityType: entityType, entityId: entityId) }
}

extension Mem0.Path.V1.Entities.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Reply.Delete { try await self.contract.v1.entities.delete(entityType: self.entityType, entityId: self.entityId) }
}
