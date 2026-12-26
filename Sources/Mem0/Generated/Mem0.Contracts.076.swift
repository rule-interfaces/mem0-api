public import Coder
public import IETF_RFC_9562
public import Mem0_Types

extension Mem0.Path.V1.Memory {
    public struct History: Sendable {
        package let contract: Mem0Contracts.API
        package let memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Mem0.Path.V1.Memory {
    public var history: Mem0.Path.V1.Memory.History { .init(contract: contract, memoryId: memoryId) }
}

extension Mem0.Path.V1.Memory.History {
    public func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.V1.Memories.History.Reply.List] { try await self.contract.v1.memories.history.list(memoryId: self.memoryId) }
}
