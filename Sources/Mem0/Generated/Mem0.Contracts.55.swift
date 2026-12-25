public import JSON

extension Mem0.Path {
    public struct V3: Sendable {
        let contract: Mem0.API
        public var memories: Mem0.Path.V3.Memories { .init(contract: contract) }

        public struct Memories: Sendable {
            let contract: Mem0.API
            public var add: Mem0.Path.V3.Memories.Add { .init(contract: contract) }
            public var search: Mem0.Path.V3.Memories.Search { .init(contract: contract) }
            public func create(_ query: Mem0.API.V3.Memories.Request.CreateQuery, _ request: Mem0.API.V3.Memories.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V3.Memories.Reply.Create {
                try await self.contract.v3.memories.create(query, request)
            }

            public struct Add: Sendable {
                let contract: Mem0.API
                public func create(
                    messages: [Mem0.API.V3.Memories.Add.Request.Create.Messages],
                    userId: String? = nil,
                    agentId: String? = nil,
                    runId: String? = nil,
                    metadata: JSON? = nil,
                    expirationDate: String? = nil,
                    customInstructions: String? = nil,
                    agentCustomInstructions: String? = nil,
                    customCategories: [[String: String]]? = nil,
                    infer: Bool? = nil,
                    appId: String? = nil,
                    immutable: Bool? = nil,
                    includes: String? = nil,
                    excludes: String? = nil,
                    enableGraph: Bool? = nil,
                    structuredDataSchema: JSON? = nil,
                    outputFormat: String? = nil,
                    promptProfileId: String? = nil,
                    temporalReasoning: Bool? = nil,
                    timezone: String? = nil,
                    observationDatetime: String? = nil,
                    observationDate: String? = nil,
                    timestamp: Int64? = nil
                ) async throws(Mem0.Failure) -> Mem0.API.V3.Memories.Add.Reply.Create {
                    try await self.contract.v3.memories.add.create(
                        Mem0.API.V3.Memories.Add.Request.Create(
                            messages: messages,
                            userId: userId,
                            agentId: agentId,
                            runId: runId,
                            metadata: metadata,
                            expirationDate: expirationDate,
                            customInstructions: customInstructions,
                            agentCustomInstructions: agentCustomInstructions,
                            customCategories: customCategories,
                            infer: infer,
                            appId: appId,
                            immutable: immutable,
                            includes: includes,
                            excludes: excludes,
                            enableGraph: enableGraph,
                            structuredDataSchema: structuredDataSchema,
                            outputFormat: outputFormat,
                            promptProfileId: promptProfileId,
                            temporalReasoning: temporalReasoning,
                            timezone: timezone,
                            observationDatetime: observationDatetime,
                            observationDate: observationDate,
                            timestamp: timestamp
                        )
                    )
                }
            }

            public struct Search: Sendable {
                let contract: Mem0.API
                public func create(
                    query: String,
                    filters: JSON,
                    showExpired: Bool? = nil,
                    topK: Int64? = nil,
                    threshold: Double? = nil,
                    rerank: Bool? = nil,
                    referenceDate: Mem0.API.V3.Memories.Search.Request.Create.ReferenceDate? = nil,
                    fields: [String]? = nil,
                    categories: [String]? = nil,
                    metadata: JSON? = nil
                ) async throws(Mem0.Failure) -> Mem0.API.V3.Memories.Search.Reply.Create {
                    try await self.contract.v3.memories.search.create(
                        Mem0.API.V3.Memories.Search.Request.Create(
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
        }
    }
}
