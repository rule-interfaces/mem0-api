public import Mem0_Types

extension Mem0.Path.Api.V1.Orgs.Org.Project {
    public struct Dream: Sendable {
        let contract: Mem0Contracts.API
        let orgId: String
        let projectId: String
    }
}

extension Mem0.Path.Api.V1.Orgs.Org.Project.Dream {
    public var config: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Config { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var stats: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Stats { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var activity: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Activity { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var runs: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Runs { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var memory: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Memory { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public var preview: Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Preview { .init(contract: contract, orgId: orgId, projectId: projectId) }

    public func run(_ runId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.Run { .init(contract: contract, orgId: orgId, projectId: projectId, runId: runId) }

    public func memory(_ memoryId: String) -> Mem0.Path.Api.V1.Orgs.Org.Project.Dream.MemoryStep { .init(contract: contract, orgId: orgId, projectId: projectId, memoryId: memoryId) }
}
