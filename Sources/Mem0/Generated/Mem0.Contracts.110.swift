public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep {
    public struct Sources: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
        let memoryId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep.Sources {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get {
        try await self.contract.api.v1.orgs.organizations.projects.dream.memory.sources.get(orgId: self.orgId, projectId: self.projectId, memoryId: self.memoryId)
    }
}
