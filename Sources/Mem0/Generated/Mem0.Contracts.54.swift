extension Mem0.Path {
    public struct V2: Sendable {
        let contract: Mem0.API
        public var entities: Mem0.Path.V2.Entities { .init(contract: contract) }
        public var memories: Mem0.Path.V2.Memories { .init(contract: contract) }
        public var profiles: Mem0.Path.V2.Profiles { .init(contract: contract) }
        public func entity(_ entityType: String, _ entityId: String) -> Mem0.Path.V2.Entity { .init(contract: contract, entityType: entityType, entityId: entityId) }

        public struct Entities: Sendable {
            let contract: Mem0.API
        }

        public struct Memories: Sendable {
            let contract: Mem0.API
            public var search: Mem0.Path.V2.Memories.Search { .init(contract: contract) }
            public func create(
                filters: Mem0.API.V2.Memories.Request.Create.Filters,
                fields: [String]? = nil,
                page: Int64? = nil,
                pageSize: Int64? = nil,
                orgId: String? = nil,
                projectId: String? = nil
            ) async throws(Mem0.Failure) -> [Mem0.API.V2.Memories.Reply.Create] {
                try await self.contract.v2.memories.create(Mem0.API.V2.Memories.Request.Create(filters: filters, fields: fields, page: page, pageSize: pageSize, orgId: orgId, projectId: projectId))
            }

            public struct Search: Sendable {
                let contract: Mem0.API
                public func create(
                    query: String,
                    filters: Mem0.API.V2.Memories.Search.Request.Create.Filters,
                    version: String? = nil,
                    topK: Int64? = nil,
                    fields: [String]? = nil,
                    rerank: Bool? = nil,
                    keywordSearch: Bool? = nil,
                    filterMemories: Bool? = nil,
                    threshold: Double? = nil,
                    orgId: String? = nil,
                    projectId: String? = nil
                ) async throws(Mem0.Failure) -> [Mem0.API.V2.Memories.Search.Reply.Create] {
                    try await self.contract.v2.memories.search.create(
                        Mem0.API.V2.Memories.Search.Request.Create(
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
        }

        public struct Profiles: Sendable {
            let contract: Mem0.API
            public var settings: Mem0.Path.V2.Profiles.Settings { .init(contract: contract) }
            public var jobs: Mem0.Path.V2.Profiles.Jobs { .init(contract: contract) }
            public func job(_ jobId: String) -> Mem0.Path.V2.Profiles.Job { .init(contract: contract, jobId: jobId) }

            public struct Settings: Sendable {
                let contract: Mem0.API
                public func get() async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Settings.Reply.Get { try await self.contract.v2.profiles.settings.get() }
                public func create(
                    enabled: Bool? = nil,
                    entities: Mem0.API.V2.Profiles.Settings.Request.Create.Entities? = nil
                ) async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Settings.Reply.Create {
                    try await self.contract.v2.profiles.settings.create(Mem0.API.V2.Profiles.Settings.Request.Create(enabled: enabled, entities: entities))
                }
            }

            public struct Jobs: Sendable {
                let contract: Mem0.API
                public func create(
                    _ headers: Mem0.API.V2.Profiles.Jobs.Request.CreateHeaders,
                    _ request: Mem0.API.V2.Profiles.Jobs.Request.Create
                ) async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Jobs.Reply.Create { try await self.contract.v2.profiles.jobs.create(headers, request) }
            }

            public struct Job: Sendable {
                let contract: Mem0.API
                let jobId: String
                public func get() async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Jobs.Reply.Get { try await self.contract.v2.profiles.jobs.get(jobId: self.jobId) }
            }
        }

        public struct Entity: Sendable {
            let contract: Mem0.API
            let entityType: String
            let entityId: String
            public var profile: Mem0.Path.V2.Entity.Profile { .init(contract: contract, entityType: entityType, entityId: entityId) }
            public func list() async throws(Mem0.Failure) -> [Mem0.API.V2.Entities.Reply.List] { try await self.contract.v2.entities.list(entityType: self.entityType, entityId: self.entityId) }
            public func delete() async throws(Mem0.Failure) -> Mem0.API.V2.Entities.Reply.Delete { try await self.contract.v2.entities.delete(entityType: self.entityType, entityId: self.entityId) }

            public struct Profile: Sendable {
                let contract: Mem0.API
                let entityType: String
                let entityId: String
                public func get() async throws(Mem0.Failure) -> Mem0.API.V2.Entities.Profile.Reply.Get {
                    try await self.contract.v2.entities.profile.get(entityType: self.entityType, entityId: self.entityId)
                }
            }
        }
    }
}
