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
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Summary.Request.Create) async throws(Mem0.Failure) -> [JSON]
        }
    }
}

extension Mem0Contracts.API.V1.Summary: HTTP.Interface {}

extension Mem0Contracts.API.V1.Summary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/summary"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Summary.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Summary {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Summary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: JSON

        public init(filters: JSON) {
            self.filters = filters
        }
    }
}
