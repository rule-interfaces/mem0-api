public import JSON
public import Mem0_Types

extension Mem0.Path.V1.Memories {
    public struct Search: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Memories {
    public var search: Mem0.Path.V1.Memories.Search { .init(contract: contract) }
}

extension Mem0.Path.V1.Memories.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        query: String,
        agentId: String? = nil,
        userId: String? = nil,
        appId: String? = nil,
        runId: String? = nil,
        metadata: JSON? = nil,
        topK: Int64? = nil,
        fields: [String]? = nil,
        rerank: Bool? = nil,
        keywordSearch: Bool? = nil,
        outputFormat: String? = nil,
        orgId: String? = nil,
        projectId: String? = nil,
        filterMemories: Bool? = nil,
        categories: [String]? = nil,
        onlyMetadataBasedSearch: Bool? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Search.Reply.Create {
        try await self.contract.v1.memories.search.create(
            Mem0Contracts.API.V1.Memories.Search.Request.Create(
                query: query,
                agentId: agentId,
                userId: userId,
                appId: appId,
                runId: runId,
                metadata: metadata,
                topK: topK,
                fields: fields,
                rerank: rerank,
                keywordSearch: keywordSearch,
                outputFormat: outputFormat,
                orgId: orgId,
                projectId: projectId,
                filterMemories: filterMemories,
                categories: categories,
                onlyMetadataBasedSearch: onlyMetadataBasedSearch
            )
        )
    }
}
