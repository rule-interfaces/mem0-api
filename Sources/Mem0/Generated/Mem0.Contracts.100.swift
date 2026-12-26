public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public struct Dream: Sendable {
        package let contract: Mem0Contracts.API
        package let orgId: String
        package let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public var dream: Mem0.Path.Api.V1.Orgs.Org.Project.Dream { .init(contract: contract, orgId: orgId, projectId: projectId) }
}
