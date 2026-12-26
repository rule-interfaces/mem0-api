public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Entities: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var entities: Mem0.Path.V1.Entities { .init(contract: contract) }
}

extension Mem0.Path.V1.Entities {
    public func get(orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Reply.Get {
        try await self.contract.v1.entities.get(Mem0Contracts.API.V1.Entities.Request.GetQuery(orgId: orgId, projectId: projectId))
    }
}
