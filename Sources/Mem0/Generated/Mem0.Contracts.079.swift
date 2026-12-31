public import Mem0_Types

extension Mem0.Path.V2 {
    public struct Memories: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2 {
    public var memories: Mem0.Path.V2.Memories { .init(contract: contract) }
}

extension Mem0.Path.V2.Memories {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        filters: Mem0Contracts.API.V2.Memories.Request.Create.Filters,
        fields: [String]? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        orgId: String? = nil,
        projectId: String? = nil
    ) async throws(Mem0.Failure) -> [Mem0Contracts.API.V2.Memories.Reply.Create] {
        try await self.contract.v2.memories.create(Mem0Contracts.API.V2.Memories.Request.Create(filters: filters, fields: fields, page: page, pageSize: pageSize, orgId: orgId, projectId: projectId))
    }
}
