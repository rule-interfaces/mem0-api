public import Coder
public import HTTP
import HTTP_Router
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

extension Mem0Contracts.API.V3.Memories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V3.Memories.Add.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Add.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add: HTTP.Interface {}

extension Mem0Contracts.API.V3.Memories.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/memories/add"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V3.Memories.Add.Request.Create.self)
    }
}

extension Mem0Contracts.API.V3.Memories.Add {
    public enum Request {}
}

extension Mem0Contracts.API.V3.Memories.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages]
        public var userId: String?
        public var agentId: String?
        public var runId: String?
        public var metadata: JSON?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var customInstructions: String?
        public var agentCustomInstructions: String?
        public var customCategories: [[String: String]]?
        public var infer: Bool?
        public var appId: String?
        public var immutable: Bool?
        public var includes: String?
        public var excludes: String?
        public var enableGraph: Bool?
        public var structuredDataSchema: JSON?
        public var outputFormat: String?
        public var promptProfileId: String?
        public var temporalReasoning: Bool?
        public var timezone: String?
        public var observationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var observationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var timestamp: Int64?

        public init(
            messages: [Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages],
            userId: String? = nil,
            agentId: String? = nil,
            runId: String? = nil,
            metadata: JSON? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            customInstructions: String? = nil,
            agentCustomInstructions: String? = nil,
            customCategories: [[String: String]]? = nil,
            infer: Bool? = nil,
            appId: String? = nil,
            immutable: Bool? = nil,
            includes: String? = nil,
            excludes: String? = nil,
            enableGraph: Bool? = nil,
            structuredDataSchema: JSON? = nil,
            outputFormat: String? = nil,
            promptProfileId: String? = nil,
            temporalReasoning: Bool? = nil,
            timezone: String? = nil,
            observationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            observationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            timestamp: Int64? = nil
        ) {
            self.messages = messages
            self.userId = userId
            self.agentId = agentId
            self.runId = runId
            self.metadata = metadata
            self.expirationDate = expirationDate
            self.customInstructions = customInstructions
            self.agentCustomInstructions = agentCustomInstructions
            self.customCategories = customCategories
            self.infer = infer
            self.appId = appId
            self.immutable = immutable
            self.includes = includes
            self.excludes = excludes
            self.enableGraph = enableGraph
            self.structuredDataSchema = structuredDataSchema
            self.outputFormat = outputFormat
            self.promptProfileId = promptProfileId
            self.temporalReasoning = temporalReasoning
            self.timezone = timezone
            self.observationDatetime = observationDatetime
            self.observationDate = observationDate
            self.timestamp = timestamp
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add {
    public enum Reply {}
}

extension Mem0Contracts.API.V3.Memories.Add.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var status: Mem0Contracts.API.V3.Memories.Add.Reply.Create.Status?
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var results: [Mem0Contracts.API.V3.Memories.Add.Reply.Create.Results]?

        public init(
            message: String? = nil,
            status: Mem0Contracts.API.V3.Memories.Add.Reply.Create.Status? = nil,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            results: [Mem0Contracts.API.V3.Memories.Add.Reply.Create.Results]? = nil
        ) {
            self.message = message
            self.status = status
            self.eventId = eventId
            self.results = results
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case other(String)
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages.Role
        public var content: String

        public init(role: Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages.Role, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var memory: String?

        public init(memory: String? = nil) {
            self.memory = memory
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}

extension Mem0Contracts.API.V3.Memories.Add.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var data: Mem0Contracts.API.V3.Memories.Add.Reply.Create.Results.Data?
        public var event: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, data: Mem0Contracts.API.V3.Memories.Add.Reply.Create.Results.Data? = nil, event: String? = nil) {
            self.id = id
            self.data = data
            self.event = event
        }
    }
}
