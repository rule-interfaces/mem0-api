public import Mem0_Types

extension Mem0.Path.V3 {
    public struct Memories: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V3 {
    public var memories: Mem0.Path.V3.Memories { .init(contract: contract) }
}

extension Mem0.Path.V3.Memories {
    public func create(
        _ query: Mem0Contracts.API.V3.Memories.Request.CreateQuery,
        _ request: Mem0Contracts.API.V3.Memories.Request.Create
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Reply.Create {
        try await self.contract.v3.memories.create(query, request)
    }
}
