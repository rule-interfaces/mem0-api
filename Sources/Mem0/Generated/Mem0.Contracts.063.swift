public import Coder
public import IETF_RFC_3339
public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Memories: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Memories {
    public var events: Mem0.Path.V1.Memories.Events { .init(contract: contract) }

    public var search: Mem0.Path.V1.Memories.Search { .init(contract: contract) }

    public func callAsFunction(_ entityType: String, _ entityId: String) -> Mem0.Path.V1.Memories.Item { .init(contract: contract, entityType: entityType, entityId: entityId) }

    public func get(
        userId: String? = nil,
        agentId: String? = nil,
        appId: String? = nil,
        runId: String? = nil,
        metadata: [String: String]? = nil,
        categories: [String]? = nil,
        orgId: String? = nil,
        projectId: String? = nil,
        fields: [String]? = nil,
        keywords: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        limit: Int64? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.GetQuery {
        try await self.contract.v1.memories.get(
            Mem0Contracts.API.V1.Memories.Request.GetQueryQuery(
                userId: userId,
                agentId: agentId,
                appId: appId,
                runId: runId,
                metadata: metadata,
                categories: categories,
                orgId: orgId,
                projectId: projectId,
                fields: fields,
                keywords: keywords,
                page: page,
                pageSize: pageSize,
                limit: limit,
                startDate: startDate,
                endDate: endDate
            )
        )
    }

    public func create(
        messages: [[String: String]]? = nil,
        agentId: String? = nil,
        userId: String? = nil,
        appId: String? = nil,
        runId: String? = nil,
        metadata: JSON? = nil,
        includes: String? = nil,
        excludes: String? = nil,
        infer: Bool? = nil,
        outputFormat: String? = nil,
        customCategories: JSON? = nil,
        customInstructions: String? = nil,
        agentCustomInstructions: String? = nil,
        immutable: Bool? = nil,
        asyncMode: Bool? = nil,
        timestamp: Int64? = nil,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        orgId: String? = nil,
        projectId: String? = nil,
        version: String? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.Create {
        try await self.contract.v1.memories.create(
            Mem0Contracts.API.V1.Memories.Request.Create(
                messages: messages,
                agentId: agentId,
                userId: userId,
                appId: appId,
                runId: runId,
                metadata: metadata,
                includes: includes,
                excludes: excludes,
                infer: infer,
                outputFormat: outputFormat,
                customCategories: customCategories,
                customInstructions: customInstructions,
                agentCustomInstructions: agentCustomInstructions,
                immutable: immutable,
                asyncMode: asyncMode,
                timestamp: timestamp,
                expirationDate: expirationDate,
                orgId: orgId,
                projectId: projectId,
                version: version
            )
        )
    }

    public func delete(
        userId: String? = nil,
        agentId: String? = nil,
        appId: String? = nil,
        runId: String? = nil,
        metadata: [String: String]? = nil,
        orgId: String? = nil,
        projectId: String? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Reply.DeleteQuery {
        try await self.contract.v1.memories.delete(
            Mem0Contracts.API.V1.Memories.Request.DeleteQueryQuery(userId: userId, agentId: agentId, appId: appId, runId: runId, metadata: metadata, orgId: orgId, projectId: projectId)
        )
    }
}
