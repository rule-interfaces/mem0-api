public import JSON

extension Mem0.Path {
    public struct Api: Sendable {
        let contract: Mem0.API
        public var v1: Mem0.Path.Api.V1 { .init(contract: contract) }

        public struct V1: Sendable {
            let contract: Mem0.API
            public var orgs: Mem0.Path.Api.V1.Orgs { .init(contract: contract) }
            public var webhooks: Mem0.Path.Api.V1.Webhooks { .init(contract: contract) }
            public func webhook(_ webhookId: String) -> Mem0.Path.Api.V1.Webhook { .init(contract: contract, webhookId: webhookId) }

            public struct Orgs: Sendable {
                let contract: Mem0.API
                public var organizations: Mem0.Path.Api.V1.Orgs.Organizations { .init(contract: contract) }
                public func org(_ orgId: String) -> Mem0.Path.Api.V1.Orgs.Org { .init(contract: contract, orgId: orgId) }

                public struct Organizations: Sendable {
                    let contract: Mem0.API
                    public func list() async throws(Mem0.Failure) -> [Mem0.API.Api.V1.Orgs.Organizations.Reply.List] { try await self.contract.api.v1.orgs.organizations.list() }
                    public func create(name: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Create {
                        try await self.contract.api.v1.orgs.organizations.create(Mem0.API.Api.V1.Orgs.Organizations.Request.Create(name: name))
                    }
                }

                public struct Org: Sendable {
                    let contract: Mem0.API
                    let orgId: String
                    public var members: Mem0.Path.Api.V1.Orgs.Org.Members { .init(contract: contract, orgId: orgId) }
                    public var projects: Mem0.Path.Api.V1.Orgs.Org.Projects { .init(contract: contract, orgId: orgId) }
                    public func project(_ projectId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project { .init(contract: contract, orgId: orgId, projectId: projectId) }
                    public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Get { try await self.contract.api.v1.orgs.organizations.get(orgId: self.orgId) }
                    public func delete() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Delete { try await self.contract.api.v1.orgs.organizations.delete(orgId: self.orgId) }

                    public struct Members: Sendable {
                        let contract: Mem0.API
                        let orgId: String
                        public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Members.Reply.Get {
                            try await self.contract.api.v1.orgs.organizations.members.get(orgId: self.orgId)
                        }
                        public func create(email: String, role: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Members.Reply.Create {
                            try await self.contract.api.v1.orgs.organizations.members.create(orgId: self.orgId, Mem0.API.Api.V1.Orgs.Organizations.Members.Request.Create(email: email, role: role))
                        }
                        public func replace(email: String, role: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Members.Reply.Replace {
                            try await self.contract.api.v1.orgs.organizations.members.replace(orgId: self.orgId, Mem0.API.Api.V1.Orgs.Organizations.Members.Request.Replace(email: email, role: role))
                        }
                        public func delete(email: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Members.Reply.Delete {
                            try await self.contract.api.v1.orgs.organizations.members.delete(orgId: self.orgId, Mem0.API.Api.V1.Orgs.Organizations.Members.Request.Delete(email: email))
                        }
                    }

                    public struct Projects: Sendable {
                        let contract: Mem0.API
                        let orgId: String
                        public func list() async throws(Mem0.Failure) -> [Mem0.API.Api.V1.Orgs.Organizations.Projects.Reply.List] {
                            try await self.contract.api.v1.orgs.organizations.projects.list(orgId: self.orgId)
                        }
                        public func create(name: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Reply.Create {
                            try await self.contract.api.v1.orgs.organizations.projects.create(orgId: self.orgId, Mem0.API.Api.V1.Orgs.Organizations.Projects.Request.Create(name: name))
                        }
                    }

                    public struct Project: Sendable {
                        let contract: Mem0.API
                        let orgId: String
                        let projectId: String
                        public var members: Mem0.Path.Api.V1.Orgs.Org.Project.Members { .init(contract: contract, orgId: orgId, projectId: projectId) }
                        public var dream: Mem0.Path.Api.V1.Orgs.Org.Project.Dream { .init(contract: contract, orgId: orgId, projectId: projectId) }
                        public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Reply.Get {
                            try await self.contract.api.v1.orgs.organizations.projects.get(orgId: self.orgId, projectId: self.projectId)
                        }
                        public func update(
                            name: String? = nil,
                            description: String? = nil,
                            customInstructions: [String]? = nil,
                            agentCustomInstructions: String? = nil,
                            customCategories: [JSON]? = nil,
                            multilingual: Bool? = nil,
                            memoryDepth: String? = nil,
                            decay: Bool? = nil,
                            enableGraph: Bool? = nil,
                            version: String? = nil
                        ) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Reply.Update {
                            try await self.contract.api.v1.orgs.organizations.projects.update(
                                orgId: self.orgId,
                                projectId: self.projectId,
                                Mem0.API.Api.V1.Orgs.Organizations.Projects.Request.Update(
                                    name: name,
                                    description: description,
                                    customInstructions: customInstructions,
                                    agentCustomInstructions: agentCustomInstructions,
                                    customCategories: customCategories,
                                    multilingual: multilingual,
                                    memoryDepth: memoryDepth,
                                    decay: decay,
                                    enableGraph: enableGraph,
                                    version: version
                                )
                            )
                        }
                        public func delete() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Reply.Delete {
                            try await self.contract.api.v1.orgs.organizations.projects.delete(orgId: self.orgId, projectId: self.projectId)
                        }

                        public struct Members: Sendable {
                            let contract: Mem0.API
                            let orgId: String
                            let projectId: String
                            public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get {
                                try await self.contract.api.v1.orgs.organizations.projects.members.get(orgId: self.orgId, projectId: self.projectId)
                            }
                            public func create(email: String, role: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Create {
                                try await self.contract.api.v1.orgs.organizations.projects.members.create(
                                    orgId: self.orgId,
                                    projectId: self.projectId,
                                    Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Create(email: email, role: role)
                                )
                            }
                            public func replace(email: String, role: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Replace {
                                try await self.contract.api.v1.orgs.organizations.projects.members.replace(
                                    orgId: self.orgId,
                                    projectId: self.projectId,
                                    Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Replace(email: email, role: role)
                                )
                            }
                            public func delete(email: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Delete {
                                try await self.contract.api.v1.orgs.organizations.projects.members.delete(
                                    orgId: self.orgId,
                                    projectId: self.projectId,
                                    Mem0.API.Api.V1.Orgs.Organizations.Projects.Members.Request.DeleteQuery(email: email)
                                )
                            }
                        }

                        public struct Dream: Sendable {
                            let contract: Mem0.API
                            let orgId: String
                            let projectId: String
                            public var config: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Config { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public var stats: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Stats { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public var activity: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Activity { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public var runs: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Runs { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public var memory: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Memory { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public var preview: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Preview { .init(contract: contract, orgId: orgId, projectId: projectId) }
                            public func run(_ runId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }
                            public func memory(_ memoryId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep {
                                .init(contract: contract, orgId: orgId, projectId: projectId, memoryId: memoryId)
                            }

                            public struct Config: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.config.get(orgId: self.orgId, projectId: self.projectId)
                                }
                                public func update(
                                    reflectionEnabled: Bool? = nil,
                                    reflectionMode: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.ReflectionMode? = nil
                                ) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.config.update(
                                        orgId: self.orgId,
                                        projectId: self.projectId,
                                        Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update(reflectionEnabled: reflectionEnabled, reflectionMode: reflectionMode)
                                    )
                                }
                            }

                            public struct Stats: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Reply.Get {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.stats.get(orgId: self.orgId, projectId: self.projectId)
                                }
                            }

                            public struct Activity: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                public func get(limit: Int64? = nil, cursor: String? = nil) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.activity.get(
                                        orgId: self.orgId,
                                        projectId: self.projectId,
                                        Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Request.GetQuery(limit: limit, cursor: cursor)
                                    )
                                }
                            }

                            public struct Runs: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                public func get(limit: Int64? = nil, cursor: String? = nil) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.runs.get(
                                        orgId: self.orgId,
                                        projectId: self.projectId,
                                        Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Request.GetQuery(limit: limit, cursor: cursor)
                                    )
                                }
                            }

                            public struct Memory: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                            }

                            public struct Preview: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                public func create() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview.Reply.Create {
                                    try await self.contract.api.v1.orgs.organizations.projects.dream.preview.create(orgId: self.orgId, projectId: self.projectId)
                                }
                            }

                            public struct Run: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                let runId: String
                                public var memories: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run.Memories { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }

                                public struct Memories: Sendable {
                                    let contract: Mem0.API
                                    let orgId: String
                                    let projectId: String
                                    let runId: String
                                    public func get(limit: Int64? = nil, cursor: String? = nil) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get
                                    {
                                        try await self.contract.api.v1.orgs.organizations.projects.dream.runs.memories.get(
                                            orgId: self.orgId,
                                            projectId: self.projectId,
                                            runId: self.runId,
                                            Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Request.GetQuery(limit: limit, cursor: cursor)
                                        )
                                    }
                                }
                            }

                            public struct MemoryStep: Sendable {
                                let contract: Mem0.API
                                let orgId: String
                                let projectId: String
                                let memoryId: String
                                public var sources: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep.Sources { .init(contract: contract, orgId: orgId, projectId: projectId, memoryId: memoryId) }

                                public struct Sources: Sendable {
                                    let contract: Mem0.API
                                    let orgId: String
                                    let projectId: String
                                    let memoryId: String
                                    public func get() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get {
                                        try await self.contract.api.v1.orgs.organizations.projects.dream.memory.sources.get(orgId: self.orgId, projectId: self.projectId, memoryId: self.memoryId)
                                    }
                                }
                            }
                        }
                    }
                }
            }

            public struct Webhooks: Sendable {
                let contract: Mem0.API
                public var projects: Mem0.Path.Api.V1.Webhooks.Projects { .init(contract: contract) }
                public func project(_ projectId: String) -> Mem0.Path.Api.V1.Webhooks.Project { .init(contract: contract, projectId: projectId) }

                public struct Projects: Sendable {
                    let contract: Mem0.API
                }

                public struct Project: Sendable {
                    let contract: Mem0.API
                    let projectId: String
                    public func list() async throws(Mem0.Failure) -> [Mem0.API.Api.V1.Webhooks.Projects.Reply.List] { try await self.contract.api.v1.webhooks.projects.list(projectId: self.projectId) }
                    public func create(
                        name: String,
                        url: String,
                        eventTypes: [Mem0.API.Api.V1.Webhooks.Projects.Request.Create.EventTypes],
                        isActive: Bool? = nil,
                        projectId: String? = nil
                    ) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Webhooks.Projects.Reply.Create {
                        try await self.contract.api.v1.webhooks.projects.create(
                            projectId: self.projectId,
                            Mem0.API.Api.V1.Webhooks.Projects.Request.Create(name: name, url: url, eventTypes: eventTypes, isActive: isActive, projectId: projectId)
                        )
                    }
                }
            }

            public struct Webhook: Sendable {
                let contract: Mem0.API
                let webhookId: String
                public func replace(
                    name: String? = nil,
                    url: String? = nil,
                    eventTypes: [Mem0.API.Api.V1.Webhooks.Request.Replace.EventTypes]? = nil
                ) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Webhooks.Reply.Replace {
                    try await self.contract.api.v1.webhooks.replace(webhookId: self.webhookId, Mem0.API.Api.V1.Webhooks.Request.Replace(name: name, url: url, eventTypes: eventTypes))
                }
                public func delete() async throws(Mem0.Failure) -> Mem0.API.Api.V1.Webhooks.Reply.Delete { try await self.contract.api.v1.webhooks.delete(webhookId: self.webhookId) }
            }
        }
    }
}
