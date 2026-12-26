public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Batch: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var batch: Mem0.Path.V1.Batch { .init(contract: contract) }
}

extension Mem0.Path.V1.Batch {
    public func replace(memories: [Mem0Contracts.API.V1.Batch.Request.Replace.Memories]) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Batch.Reply.Replace {
        try await self.contract.v1.batch.replace(Mem0Contracts.API.V1.Batch.Request.Replace(memories: memories))
    }

    public func delete(memories: [Mem0Contracts.API.V1.Batch.Request.Delete.Memories]) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Batch.Reply.Delete {
        try await self.contract.v1.batch.delete(Mem0Contracts.API.V1.Batch.Request.Delete(memories: memories))
    }
}
