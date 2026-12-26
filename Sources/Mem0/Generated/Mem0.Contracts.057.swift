public import Mem0_Types

extension Mem0.Path.V1.Entities {
    public struct Filters: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Entities {
    public var filters: Mem0.Path.V1.Entities.Filters { .init(contract: contract) }
}

extension Mem0.Path.V1.Entities.Filters {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Filters.Reply.Get { try await self.contract.v1.entities.filters.get() }
}
