public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct MemoryStep: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
        let memoryId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep {
    public var sources: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep.Sources { .init(contract: contract, orgId: orgId, projectId: projectId, memoryId: memoryId) }
}
