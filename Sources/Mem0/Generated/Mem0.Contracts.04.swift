public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            var filters: Mem0.API.V1.Entities.Filters { get }
            func get(_ query: Mem0.API.V1.Entities.Request.GetQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Entities.Reply.Get
            func delete(entityType: String, entityId: Int64) async throws(Mem0.Failure) -> Mem0.API.V1.Entities.Reply.Delete
        }
    }
}

extension Mem0.API.V1.Entities: HTTP.Interface {}

extension Mem0.API.V1.Entities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entities"
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Entities.Request.GetQuery.self)
    }
}

extension Mem0.API.V1.Entities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/entities"
        \.entityType
        \.entityId
        HTTP.Segment("")
    }
}

extension Mem0.API.V1.Entities {
    public enum Request {}
}

extension Mem0.API.V1.Entities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var orgId: String?
        public var projectId: String?

        public init(orgId: String? = nil, projectId: String? = nil) {
            self.orgId = orgId
            self.projectId = projectId
        }
    }
}

extension Mem0.API.V1.Entities {
    public enum Reply {}
}

extension Mem0.API.V1.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V1.Entities.Reply.Get.Results]
        public var next: String?
        public var previous: String?
        public var totalUsers: Int64?
        public var totalAgents: Int64?
        public var totalApps: Int64?
        public var totalRuns: Int64?

        public init(
            count: Int64,
            results: [Mem0.API.V1.Entities.Reply.Get.Results],
            next: String? = nil,
            previous: String? = nil,
            totalUsers: Int64? = nil,
            totalAgents: Int64? = nil,
            totalApps: Int64? = nil,
            totalRuns: Int64? = nil
        ) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
            self.totalUsers = totalUsers
            self.totalAgents = totalAgents
            self.totalApps = totalApps
            self.totalRuns = totalRuns
        }
    }
}

extension Mem0.API.V1.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var eventId: String?

        public init(message: String? = nil, eventId: String? = nil) {
            self.message = message
            self.eventId = eventId
        }
    }
}

extension Mem0.API.V1.Entities.Reply.Get.Results {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case agent
        case app
        case run
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "agent": .agent
                case "app": .app
                case "run": .run
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .agent: "agent"
            case .app: "app"
            case .run: "run"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V1.Entities.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: String
        public var updatedAt: String
        public var owner: String
        public var type: Mem0.API.V1.Entities.Reply.Get.Results.TypeValue
        public var metadata: JSON?

        public init(id: String, name: String, createdAt: String, updatedAt: String, owner: String, type: Mem0.API.V1.Entities.Reply.Get.Results.TypeValue, metadata: JSON? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.owner = owner
            self.type = type
            self.metadata = metadata
        }
    }
}
