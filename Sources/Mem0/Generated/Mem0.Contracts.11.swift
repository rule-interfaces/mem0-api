public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1.Memories {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(memoryId: String) async throws(Mem0.Failure) -> [Mem0.API.V1.Memories.History.Reply.List]
        }
    }
}

extension Mem0.API.V1.Memories.History: HTTP.Interface {}

extension Mem0.API.V1.Memories.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories"
        \.memoryId
        "history"
        HTTP.Segment("")
    }
}

extension Mem0.API.V1.Memories.History {
    public enum Reply {}
}

extension Mem0.API.V1.Memories.History.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memoryId: String
        public var input: [Mem0.API.V1.Memories.History.Reply.List.Input]
        public var newMemory: String
        public var userId: String
        public var event: Mem0.API.V1.Memories.History.Reply.List.Event
        public var createdAt: String
        public var updatedAt: String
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
            input: [Mem0.API.V1.Memories.History.Reply.List.Input],
            newMemory: String,
            userId: String,
            event: Mem0.API.V1.Memories.History.Reply.List.Event,
            createdAt: String,
            updatedAt: String,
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
            self.input = input
            self.newMemory = newMemory
            self.userId = userId
            self.event = event
            self.createdAt = createdAt
            self.updatedAt = updatedAt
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

extension Mem0.API.V1.Memories.History.Reply.List.Input {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case assistant
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "assistant": .assistant
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .assistant: "assistant"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V1.Memories.History.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: Mem0.API.V1.Memories.History.Reply.List.Input.Role
        public var content: String

        public init(role: Mem0.API.V1.Memories.History.Reply.List.Input.Role, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0.API.V1.Memories.History.Reply.List {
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
