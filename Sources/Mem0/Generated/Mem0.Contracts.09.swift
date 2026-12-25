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

extension Mem0.API.V1.Memories {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Mem0.API.V1.Memories.Events.Request.GetQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Events.Reply.Get
        }
    }
}

extension Mem0.API.V1.Memories.Events: HTTP.Interface {}

extension Mem0.API.V1.Memories.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories/events"
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Memories.Events.Request.GetQuery.self)
    }
}

extension Mem0.API.V1.Memories.Events {
    public enum Request {}
}

extension Mem0.API.V1.Memories.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension Mem0.API.V1.Memories.Events {
    public enum Reply {}
}

extension Mem0.API.V1.Memories.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V1.Memories.Events.Reply.Get.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0.API.V1.Memories.Events.Reply.Get.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0.API.V1.Memories.Events.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?

        public init(role: String? = nil, content: String? = nil) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0.API.V1.Memories.Events.Reply.Get.Results {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case aDD
        case uPDATE
        case dELETE
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ADD": .aDD
                case "UPDATE": .uPDATE
                case "DELETE": .dELETE
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .aDD: "ADD"
            case .uPDATE: "UPDATE"
            case .dELETE: "DELETE"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V1.Memories.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memoryId: String
        public var newMemory: String
        public var userId: String
        public var createdAt: String
        public var event: Mem0.API.V1.Memories.Events.Reply.Get.Results.Event
        public var updatedAt: String
        public var input: [Mem0.API.V1.Memories.Events.Reply.Get.Results.Input]?
        public var oldMemory: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var categories: [String]?
        public var previousEmbeddingQwen: String?
        public var embeddingQwen: String?
        public var metadata: JSON?

        public init(
            id: String,
            memoryId: String,
            newMemory: String,
            userId: String,
            createdAt: String,
            event: Mem0.API.V1.Memories.Events.Reply.Get.Results.Event,
            updatedAt: String,
            input: [Mem0.API.V1.Memories.Events.Reply.Get.Results.Input]? = nil,
            oldMemory: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            categories: [String]? = nil,
            previousEmbeddingQwen: String? = nil,
            embeddingQwen: String? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.memoryId = memoryId
            self.newMemory = newMemory
            self.userId = userId
            self.createdAt = createdAt
            self.event = event
            self.updatedAt = updatedAt
            self.input = input
            self.oldMemory = oldMemory
            self.agentId = agentId
            self.appId = appId
            self.sessionId = sessionId
            self.categories = categories
            self.previousEmbeddingQwen = previousEmbeddingQwen
            self.embeddingQwen = embeddingQwen
            self.metadata = metadata
        }
    }
}
