public import JSON

extension Mem0.Path {
    public struct V1: Sendable {
        let contract: Mem0.API
        public var agents: Mem0.Path.V1.Agents { .init(contract: contract) }
        public var apps: Mem0.Path.V1.Apps { .init(contract: contract) }
        public var entities: Mem0.Path.V1.Entities { .init(contract: contract) }
        public var events: Mem0.Path.V1.Events { .init(contract: contract) }
        public var event: Mem0.Path.V1.Event { .init(contract: contract) }
        public var exports: Mem0.Path.V1.Exports { .init(contract: contract) }
        public var memories: Mem0.Path.V1.Memories { .init(contract: contract) }
        public var runs: Mem0.Path.V1.Runs { .init(contract: contract) }
        public var stats: Mem0.Path.V1.Stats { .init(contract: contract) }
        public var ping: Mem0.Path.V1.Ping { .init(contract: contract) }
        public var summary: Mem0.Path.V1.Summary { .init(contract: contract) }
        public var users: Mem0.Path.V1.Users { .init(contract: contract) }
        public var feedback: Mem0.Path.V1.Feedback { .init(contract: contract) }
        public var batch: Mem0.Path.V1.Batch { .init(contract: contract) }
        public func event(_ eventId: String) -> Mem0.Path.V1.EventStep { .init(contract: contract, eventId: eventId) }
        public func memory(_ memoryId: String) -> Mem0.Path.V1.Memory { .init(contract: contract, memoryId: memoryId) }

        public struct Agents: Sendable {
            let contract: Mem0.API
            public func create(agentId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.AgentResponse {
                try await self.contract.v1.agents.create(Mem0.API.V1.Agents.Request.Create(agentId: agentId, name: name, metadata: metadata))
            }
        }

        public struct Apps: Sendable {
            let contract: Mem0.API
            public func create(appId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.AppResponse {
                try await self.contract.v1.apps.create(Mem0.API.V1.Apps.Request.Create(appId: appId, name: name, metadata: metadata))
            }
        }

        public struct Entities: Sendable {
            let contract: Mem0.API
            public var filters: Mem0.Path.V1.Entities.Filters { .init(contract: contract) }
            public func callAsFunction(_ entityType: String, _ entityId: Int64) -> Mem0.Path.V1.Entities.Item { .init(contract: contract, entityType: entityType, entityId: entityId) }
            public func get(orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Entities.Reply.Get {
                try await self.contract.v1.entities.get(Mem0.API.V1.Entities.Request.GetQuery(orgId: orgId, projectId: projectId))
            }

            public struct Filters: Sendable {
                let contract: Mem0.API
                public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Entities.Filters.Reply.Get { try await self.contract.v1.entities.filters.get() }
            }

            public struct Item: Sendable {
                let contract: Mem0.API
                let entityType: String
                let entityId: Int64
                public func delete() async throws(Mem0.Failure) -> Mem0.API.V1.Entities.Reply.Delete {
                    try await self.contract.v1.entities.delete(entityType: self.entityType, entityId: self.entityId)
                }
            }
        }

        public struct Events: Sendable {
            let contract: Mem0.API
            public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Events.Reply.Get { try await self.contract.v1.events.get() }
        }

        public struct Event: Sendable {
            let contract: Mem0.API
        }

        public struct Exports: Sendable {
            let contract: Mem0.API
            public var get: Mem0.Path.V1.Exports.Get { .init(contract: contract) }
            public func create(schema: JSON, filters: JSON? = nil, orgId: String? = nil, projectId: String? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Exports.Reply.Create {
                try await self.contract.v1.exports.create(Mem0.API.V1.Exports.Request.Create(schema: schema, filters: filters, orgId: orgId, projectId: projectId))
            }

            public struct Get: Sendable {
                let contract: Mem0.API
                public func create(
                    memoryExportId: String? = nil,
                    filters: Mem0.API.V1.Exports.Get.Request.Create.Filters? = nil,
                    orgId: String? = nil,
                    projectId: String? = nil
                ) async throws(Mem0.Failure) -> JSON {
                    try await self.contract.v1.exports.get.create(Mem0.API.V1.Exports.Get.Request.Create(memoryExportId: memoryExportId, filters: filters, orgId: orgId, projectId: projectId))
                }
            }
        }

        public struct Memories: Sendable {
            let contract: Mem0.API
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
            ) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetQuery {
                try await self.contract.v1.memories.get(
                    Mem0.API.V1.Memories.Request.GetQueryQuery(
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
                expirationDate: String? = nil,
                orgId: String? = nil,
                projectId: String? = nil,
                version: String? = nil
            ) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.Create {
                try await self.contract.v1.memories.create(
                    Mem0.API.V1.Memories.Request.Create(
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
            ) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.DeleteQuery {
                try await self.contract.v1.memories.delete(
                    Mem0.API.V1.Memories.Request.DeleteQueryQuery(userId: userId, agentId: agentId, appId: appId, runId: runId, metadata: metadata, orgId: orgId, projectId: projectId)
                )
            }

            public struct Events: Sendable {
                let contract: Mem0.API
                public func get(page: Int64? = nil, limit: Int64? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Events.Reply.Get {
                    try await self.contract.v1.memories.events.get(Mem0.API.V1.Memories.Events.Request.GetQuery(page: page, limit: limit))
                }
            }

            public struct Search: Sendable {
                let contract: Mem0.API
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
                ) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Search.Reply.Create {
                    try await self.contract.v1.memories.search.create(
                        Mem0.API.V1.Memories.Search.Request.Create(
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

            public struct Item: Sendable {
                let contract: Mem0.API
                let entityType: String
                let entityId: String
                public func get(page: Int64? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetEntityType {
                    try await self.contract.v1.memories.get(entityType: self.entityType, entityId: self.entityId, Mem0.API.V1.Memories.Request.GetEntityTypeQuery(page: page))
                }
            }
        }

        public struct Runs: Sendable {
            let contract: Mem0.API
            public func create(runId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.RunResponse {
                try await self.contract.v1.runs.create(Mem0.API.V1.Runs.Request.Create(runId: runId, name: name, metadata: metadata))
            }
        }

        public struct Stats: Sendable {
            let contract: Mem0.API
            public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Stats.Reply.Get { try await self.contract.v1.stats.get() }
        }

        public struct Ping: Sendable {
            let contract: Mem0.API
            public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Ping.Reply.Get { try await self.contract.v1.ping.get() }
        }

        public struct Summary: Sendable {
            let contract: Mem0.API
            public func create(filters: JSON) async throws(Mem0.Failure) -> [JSON] { try await self.contract.v1.summary.create(Mem0.API.V1.Summary.Request.Create(filters: filters)) }
        }

        public struct Users: Sendable {
            let contract: Mem0.API
            public func create(userId: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.UserResponse {
                try await self.contract.v1.users.create(Mem0.API.V1.Users.Request.Create(userId: userId, metadata: metadata))
            }
        }

        public struct Feedback: Sendable {
            let contract: Mem0.API
            public func create(
                memoryId: String,
                feedback: Mem0.API.V1.Feedback.Request.Create.Feedback? = nil,
                feedbackReason: String? = nil
            ) async throws(Mem0.Failure) -> Mem0.API.V1.Feedback.Reply.Create {
                try await self.contract.v1.feedback.create(Mem0.API.V1.Feedback.Request.Create(memoryId: memoryId, feedback: feedback, feedbackReason: feedbackReason))
            }
        }

        public struct Batch: Sendable {
            let contract: Mem0.API
            public func replace(memories: [Mem0.API.V1.Batch.Request.Replace.Memories]) async throws(Mem0.Failure) -> Mem0.API.V1.Batch.Reply.Replace {
                try await self.contract.v1.batch.replace(Mem0.API.V1.Batch.Request.Replace(memories: memories))
            }
            public func delete(memories: [Mem0.API.V1.Batch.Request.Delete.Memories]) async throws(Mem0.Failure) -> Mem0.API.V1.Batch.Reply.Delete {
                try await self.contract.v1.batch.delete(Mem0.API.V1.Batch.Request.Delete(memories: memories))
            }
        }

        public struct EventStep: Sendable {
            let contract: Mem0.API
            let eventId: String
            public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Event.Reply.Get { try await self.contract.v1.event.get(eventId: self.eventId) }
        }

        public struct Memory: Sendable {
            let contract: Mem0.API
            let memoryId: String
            public var history: Mem0.Path.V1.Memory.History { .init(contract: contract, memoryId: memoryId) }
            public func get() async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetMemoryId { try await self.contract.v1.memories.get(memoryId: self.memoryId) }
            public func replace(text: String? = nil, metadata: JSON? = nil, expirationDate: String? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.Replace {
                try await self.contract.v1.memories.replace(memoryId: self.memoryId, Mem0.API.V1.Memories.Request.Replace(text: text, metadata: metadata, expirationDate: expirationDate))
            }
            public func delete(deleteLinked: Bool? = nil) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.DeleteMemoryId {
                try await self.contract.v1.memories.delete(memoryId: self.memoryId, Mem0.API.V1.Memories.Request.DeleteMemoryIdQuery(deleteLinked: deleteLinked))
            }

            public struct History: Sendable {
                let contract: Mem0.API
                let memoryId: String
                public func list() async throws(Mem0.Failure) -> [Mem0.API.V1.Memories.History.Reply.List] { try await self.contract.v1.memories.history.list(memoryId: self.memoryId) }
            }
        }
    }
}
