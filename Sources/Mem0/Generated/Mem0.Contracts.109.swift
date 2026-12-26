public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct MemoryStep: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
        package let memoryId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public func memory(_ memoryId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep { .init(contract: contract, orgId: orgId, projectId: projectId, memoryId: memoryId) }
}
