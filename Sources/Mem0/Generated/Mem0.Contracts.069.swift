public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Ping: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var ping: Mem0.Path.V1.Ping { .init(contract: contract) }
}

extension Mem0.Path.V1.Ping {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Ping.Reply.Get { try await self.contract.v1.ping.get() }
}
