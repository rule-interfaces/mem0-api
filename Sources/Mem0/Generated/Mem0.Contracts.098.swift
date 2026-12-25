public import JSON
public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org {
    public struct Project: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public var members: Mem0.Path.Api.V1.Orgs.Org.Project.Members { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var dream: Mem0.Path.Api.V1.Orgs.Org.Project.Dream { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Get {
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
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Update {
        try await self.contract.api.v1.orgs.organizations.projects.update(
            orgId: self.orgId,
            projectId: self.projectId,
            Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Update(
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

    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Delete {
        try await self.contract.api.v1.orgs.organizations.projects.delete(orgId: self.orgId, projectId: self.projectId)
    }
}
