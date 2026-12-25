public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Stats: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Stats {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Stats.Reply.Get { try await self.contract.v1.stats.get() }
}
