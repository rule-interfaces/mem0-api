public import Mem0_Types

extension Mem0.Path.V2.Profiles {
    public struct Jobs: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2.Profiles {
    public var jobs: Mem0.Path.V2.Profiles.Jobs { .init(contract: contract) }
}

extension Mem0.Path.V2.Profiles.Jobs {
    public func create(
        operation: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.Operation,
        idempotencyKey: String,
        entityId: String? = nil,
        limit: Int64? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Create {
        try await self.contract.v2.profiles.jobs.create(
            Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            Mem0Contracts.API.V2.Profiles.Jobs.Request.Create(operation: operation, entityId: entityId, limit: limit)
        )
    }
}
