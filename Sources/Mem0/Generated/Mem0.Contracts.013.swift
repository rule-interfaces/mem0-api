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
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Runs.Request.Create) async throws(Mem0.Failure) -> Mem0.RunResponse
        }
    }
}

extension Mem0Contracts.API.V1.Runs: HTTP.Interface {}

extension Mem0Contracts.API.V1.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/runs"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Runs.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Runs {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var runId: String
        public var name: String
        public var metadata: JSON?

        public init(runId: String, name: String, metadata: JSON? = nil) {
            self.runId = runId
            self.name = name
            self.metadata = metadata
        }
    }
}
