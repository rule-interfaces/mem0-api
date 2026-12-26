public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Agents: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var agents: Mem0.Path.V1.Agents { .init(contract: contract) }
}

extension Mem0.Path.V1.Agents {
    public func create(agentId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.AgentResponse {
        try await self.contract.v1.agents.create(Mem0Contracts.API.V1.Agents.Request.Create(agentId: agentId, name: name, metadata: metadata))
    }
}
