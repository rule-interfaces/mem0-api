public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Run: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
        let runId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run {
    public var memories: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run.Memories { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }
}
