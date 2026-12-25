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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Users.Request.Create) async throws(Mem0.Failure) -> Mem0.UserResponse
        }
    }
}

extension Mem0Contracts.API.V1.Users: HTTP.Interface {}

extension Mem0Contracts.API.V1.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Users.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Users {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var metadata: JSON?

        public init(userId: String, metadata: JSON? = nil) {
            self.userId = userId
            self.metadata = metadata
        }
    }
}
