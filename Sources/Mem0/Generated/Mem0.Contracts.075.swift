public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Memory: Sendable {
        package let contract: Mem0Contracts.API
        package let memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Mem0.Path.V1 {
    public func memory(_ memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Mem0.Path.V1.Memory { .init(contract: contract, memoryId: memoryId) }
}

extension Mem0.Path.V1.Memory {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.GetMemoryId { try await self.contract.v1.memories.get(memoryId: self.memoryId) }

    public func replace(
        text: String? = nil,
        metadata: JSON? = nil,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.Replace {
        try await self.contract.v1.memories.replace(memoryId: self.memoryId, Mem0Contracts.API.V1.Memories.Request.Replace(text: text, metadata: metadata, expirationDate: expirationDate))
    }

    public func delete(deleteLinked: Bool? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.DeleteMemoryId {
        try await self.contract.v1.memories.delete(memoryId: self.memoryId, Mem0Contracts.API.V1.Memories.Request.DeleteMemoryIdQuery(deleteLinked: deleteLinked))
    }
}
