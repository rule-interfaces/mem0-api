public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Exports: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var exports: Mem0.Path.V1.Exports { .init(contract: contract) }
}

extension Mem0.Path.V1.Exports {
    public func create(schema: JSON, filters: JSON? = nil, orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Exports.Reply.Create {
        try await self.contract.v1.exports.create(Mem0Contracts.API.V1.Exports.Request.Create(schema: schema, filters: filters, orgId: orgId, projectId: projectId))
    }
}
