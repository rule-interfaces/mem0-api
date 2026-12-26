public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Stats: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var stats: Mem0.Path.V1.Stats { .init(contract: contract) }
}

extension Mem0.Path.V1.Stats {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Stats.Reply.Get { try await self.contract.v1.stats.get() }
}
