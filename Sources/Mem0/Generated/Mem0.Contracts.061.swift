public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Exports: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Exports {
    public var get: Mem0.Path.V1.Exports.Get { .init(contract: contract) }

    public func create(schema: JSON, filters: JSON? = nil, orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Exports.Reply.Create {
        try await self.contract.v1.exports.create(Mem0Contracts.API.V1.Exports.Request.Create(schema: schema, filters: filters, orgId: orgId, projectId: projectId))
    }
}
