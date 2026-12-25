public import Mem0_Types

extension Mem0.Path.V2.Entity {
    public struct Profile: Sendable {
        let contract: Mem0Contracts.API
        let entityType: String
        let entityId: String
    }
}

extension Mem0.Path.V2.Entity.Profile {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Entities.Profile.Reply.Get {
        try await self.contract.v2.entities.profile.get(entityType: self.entityType, entityId: self.entityId)
    }
}
