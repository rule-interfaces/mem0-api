public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Summary: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var summary: Mem0.Path.V1.Summary { .init(contract: contract) }
}

extension Mem0.Path.V1.Summary {
    public func create(filters: JSON) async throws(Mem0.Failure) -> [JSON] { try await self.contract.v1.summary.create(Mem0Contracts.API.V1.Summary.Request.Create(filters: filters)) }
}
