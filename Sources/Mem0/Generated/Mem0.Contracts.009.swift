public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1.Memories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Mem0Contracts.API.V1.Memories.Events.Request.GetQuery) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Events.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Events: HTTP.Interface {}

extension Mem0Contracts.API.V1.Memories.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories/events"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.V1.Memories.Events.Request.GetQuery.self)
    }
}

extension Mem0Contracts.API.V1.Memories.Events {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Memories.Events.Request {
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

extension Mem0Contracts.API.V1.Memories.Events {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Memories.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "UPDATE": .update
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .update: "UPDATE"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results {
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

extension Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case update
        case delete
        case other(String)
    }
}

extension Mem0Contracts.API.V1.Memories.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var newMemory: String
        public var userId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var event: Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results.Event
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var input: [Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results.Input]?
        public var oldMemory: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var categories: [String]?
        public var previousEmbeddingQwen: String?
        public var embeddingQwen: String?
        public var metadata: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            newMemory: String,
            userId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            event: Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results.Event,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            input: [Mem0Contracts.API.V1.Memories.Events.Reply.Get.Results.Input]? = nil,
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
