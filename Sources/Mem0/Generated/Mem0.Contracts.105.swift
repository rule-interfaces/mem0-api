public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Memory: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public var memory: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Memory { .init(contract: contract, orgId: orgId, projectId: projectId) }
}
