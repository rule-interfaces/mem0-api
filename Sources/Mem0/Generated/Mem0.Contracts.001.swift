public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Agents.Request.Create) async throws(Mem0.Failure) -> Mem0.AgentResponse
        }
    }
}

extension Mem0Contracts.API.V1.Agents: HTTP.Interface {}

extension Mem0Contracts.API.V1.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Agents.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Agents {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var name: String
        public var metadata: JSON?

        public init(agentId: String, name: String, metadata: JSON? = nil) {
            self.agentId = agentId
            self.name = name
            self.metadata = metadata
        }
    }
}
