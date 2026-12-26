public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Events: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var events: Mem0.Path.V1.Events { .init(contract: contract) }
}

extension Mem0.Path.V1.Events {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Events.Reply.Get { try await self.contract.v1.events.get() }
}
