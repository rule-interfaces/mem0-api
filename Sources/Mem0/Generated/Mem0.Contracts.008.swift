public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            var get: Mem0Contracts.API.V1.Exports.Get { get }
            func create(_ request: Mem0Contracts.API.V1.Exports.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Exports.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V1.Exports: HTTP.Interface {}

extension Mem0Contracts.API.V1.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/exports"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Exports.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Exports {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Exports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schema: JSON
        public var filters: JSON?
        public var orgId: String?
        public var projectId: String?

        public init(schema: JSON, filters: JSON? = nil, orgId: String? = nil, projectId: String? = nil) {
            self.schema = schema
            self.filters = filters
            self.orgId = orgId
            self.projectId = projectId
        }
    }
}

extension Mem0Contracts.API.V1.Exports {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Exports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(message: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.message = message
            self.id = id
        }
    }
}
