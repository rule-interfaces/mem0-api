public import Mem0_Types

extension Mem0.Path.V3 {
    public struct Memories: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V3.Memories {
    public var add: Mem0.Path.V3.Memories.Add { .init(contract: contract) }

    public var search: Mem0.Path.V3.Memories.Search { .init(contract: contract) }

    public func create(
        _ query: Mem0Contracts.API.V3.Memories.Request.CreateQuery,
        _ request: Mem0Contracts.API.V3.Memories.Request.Create
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Reply.Create {
        try await self.contract.v3.memories.create(query, request)
    }
}
