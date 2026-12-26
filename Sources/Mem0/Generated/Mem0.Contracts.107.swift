public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public struct Run: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
        package let runId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public func run(_ runId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }
}
