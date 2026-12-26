public import Mem0_Types

extension Mem0.Path.V2 {
    public struct Entity: Sendable {
        package let contract: Mem0Contracts.API
        package let entityType: String
        package let entityId: String
    }
}

extension Mem0.Path.V2 {
    public func entity(_ entityType: String, _ entityId: String) -> Mem0.Path.V2.Entity { .init(contract: contract, entityType: entityType, entityId: entityId) }
}

extension Mem0.Path.V2.Entity {
    public func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.V2.Entities.Reply.List] { try await self.contract.v2.entities.list(entityType: self.entityType, entityId: self.entityId) }

    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Entities.Reply.Delete { try await self.contract.v2.entities.delete(entityType: self.entityType, entityId: self.entityId) }
}
