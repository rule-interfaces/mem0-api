public import Mem0_Types

extension Mem0.Path.V1.Memories {
    public struct Events: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Memories {
    public var events: Mem0.Path.V1.Memories.Events { .init(contract: contract) }
}

extension Mem0.Path.V1.Memories.Events {
    public func get(page: Int64? = nil, limit: Int64? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Events.Reply.Get {
        try await self.contract.v1.memories.events.get(Mem0Contracts.API.V1.Memories.Events.Request.GetQuery(page: page, limit: limit))
    }
}
