public import Mem0_Types

extension Mem0.Path.V2.Memories {
    public struct Search: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2.Memories {
    public var search: Mem0.Path.V2.Memories.Search { .init(contract: contract) }
}

extension Mem0.Path.V2.Memories.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        query: String,
        filters: Mem0Contracts.API.V2.Memories.Search.Request.Create.Filters,
        version: String? = nil,
        topK: Int64? = nil,
        fields: [String]? = nil,
        rerank: Bool? = nil,
        keywordSearch: Bool? = nil,
        filterMemories: Bool? = nil,
        threshold: Double? = nil,
        orgId: String? = nil,
        projectId: String? = nil
    ) async throws(Mem0.Failure) -> [Mem0Contracts.API.V2.Memories.Search.Reply.Create] {
        try await self.contract.v2.memories.search.create(
            Mem0Contracts.API.V2.Memories.Search.Request.Create(
                query: query,
                filters: filters,
                version: version,
                topK: topK,
                fields: fields,
                rerank: rerank,
                keywordSearch: keywordSearch,
                filterMemories: filterMemories,
                threshold: threshold,
                orgId: orgId,
                projectId: projectId
            )
        )
    }
}
