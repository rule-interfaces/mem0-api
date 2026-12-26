public import JSON
public import Mem0_Types

extension Mem0.Path.V3.Memories {
    public struct Search: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V3.Memories {
    public var search: Mem0.Path.V3.Memories.Search { .init(contract: contract) }
}

extension Mem0.Path.V3.Memories.Search {
    public func create(
        query: String,
        filters: JSON,
        showExpired: Bool? = nil,
        topK: Int64? = nil,
        threshold: Double? = nil,
        rerank: Bool? = nil,
        referenceDate: Mem0Contracts.API.V3.Memories.Search.Request.Create.ReferenceDate? = nil,
        fields: [String]? = nil,
        categories: [String]? = nil,
        metadata: JSON? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Search.Reply.Create {
        try await self.contract.v3.memories.search.create(
            Mem0Contracts.API.V3.Memories.Search.Request.Create(
                query: query,
                filters: filters,
                showExpired: showExpired,
                topK: topK,
                threshold: threshold,
                rerank: rerank,
                referenceDate: referenceDate,
                fields: fields,
                categories: categories,
                metadata: metadata
            )
        )
    }
}
