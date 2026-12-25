public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            var get: Mem0.API.V1.Exports.Get { get }
            func create(_ request: Mem0.API.V1.Exports.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V1.Exports.Reply.Create
        }
    }
}

extension Mem0.API.V1.Exports: HTTP.Interface {}

extension Mem0.API.V1.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/exports"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V1.Exports.Request.Create.self)
    }
}

extension Mem0.API.V1.Exports {
    public enum Request {}
}

extension Mem0.API.V1.Exports.Request {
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

extension Mem0.API.V1.Exports {
    public enum Reply {}
}

extension Mem0.API.V1.Exports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var id: String

        public init(message: String, id: String) {
            self.message = message
            self.id = id
        }
    }
}
