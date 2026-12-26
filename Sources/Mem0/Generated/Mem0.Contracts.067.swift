public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Runs: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var runs: Mem0.Path.V1.Runs { .init(contract: contract) }
}

extension Mem0.Path.V1.Runs {
    public func create(runId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.RunResponse {
        try await self.contract.v1.runs.create(Mem0Contracts.API.V1.Runs.Request.Create(runId: runId, name: name, metadata: metadata))
    }
}
