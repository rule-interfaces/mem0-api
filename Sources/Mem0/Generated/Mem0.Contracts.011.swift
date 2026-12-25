public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Mem0.Failure) -> [Mem0Contracts.API.V1.Memories.History.Reply.List]
        }
    }
}

extension Mem0Contracts.API.V1.Memories.History: HTTP.Interface {}

extension Mem0Contracts.API.V1.Memories.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "history"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V1.Memories.History {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Memories.History.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var input: [Mem0Contracts.API.V1.Memories.History.Reply.List.Input]
        public var newMemory: String
        public var userId: String
        public var event: Mem0Contracts.API.V1.Memories.History.Reply.List.Event
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
            input: [Mem0Contracts.API.V1.Memories.History.Reply.List.Input],
            newMemory: String,
            userId: String,
            event: Mem0Contracts.API.V1.Memories.History.Reply.List.Event,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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

extension Mem0Contracts.API.V1.Memories.History.Reply.List.Input.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V1.Memories.History.Reply.List.Input {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension Mem0Contracts.API.V1.Memories.History.Reply.List.Event {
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

extension Mem0Contracts.API.V1.Memories.History.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: Mem0Contracts.API.V1.Memories.History.Reply.List.Input.Role
        public var content: String

        public init(role: Mem0Contracts.API.V1.Memories.History.Reply.List.Input.Role, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0Contracts.API.V1.Memories.History.Reply.List {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case update
        case delete
        case other(String)
    }
}
