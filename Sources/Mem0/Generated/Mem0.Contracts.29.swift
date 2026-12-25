public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V3.Memories {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0.API.V3.Memories.Add.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V3.Memories.Add.Reply.Create
        }
    }
}

extension Mem0.API.V3.Memories.Add: HTTP.Interface {}

extension Mem0.API.V3.Memories.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/memories/add"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V3.Memories.Add.Request.Create.self)
    }
}

extension Mem0.API.V3.Memories.Add {
    public enum Request {}
}

extension Mem0.API.V3.Memories.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Mem0.API.V3.Memories.Add.Request.Create.Messages]
        public var userId: String?
        public var agentId: String?
        public var runId: String?
        public var metadata: JSON?
        public var expirationDate: String?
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
        public var observationDatetime: String?
        public var observationDate: String?
        public var timestamp: Int64?

        public init(
            messages: [Mem0.API.V3.Memories.Add.Request.Create.Messages],
            userId: String? = nil,
            agentId: String? = nil,
            runId: String? = nil,
            metadata: JSON? = nil,
            expirationDate: String? = nil,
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
            observationDatetime: String? = nil,
            observationDate: String? = nil,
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

extension Mem0.API.V3.Memories.Add {
    public enum Reply {}
}

extension Mem0.API.V3.Memories.Add.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var status: Mem0.API.V3.Memories.Add.Reply.Create.Status?
        public var eventId: String?
        public var results: [Mem0.API.V3.Memories.Add.Reply.Create.Results]?

        public init(message: String? = nil, status: Mem0.API.V3.Memories.Add.Reply.Create.Status? = nil, eventId: String? = nil, results: [Mem0.API.V3.Memories.Add.Reply.Create.Results]? = nil) {
            self.message = message
            self.status = status
            self.eventId = eventId
            self.results = results
        }
    }
}

extension Mem0.API.V3.Memories.Add.Request.Create.Messages {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case assistant
        case system
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "assistant": .assistant
                case "system": .system
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .assistant: "assistant"
            case .system: "system"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V3.Memories.Add.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: Mem0.API.V3.Memories.Add.Request.Create.Messages.Role
        public var content: String

        public init(role: Mem0.API.V3.Memories.Add.Request.Create.Messages.Role, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0.API.V3.Memories.Add.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var memory: String?

        public init(memory: String? = nil) {
            self.memory = memory
        }
    }
}

extension Mem0.API.V3.Memories.Add.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pENDING
        case sUCCEEDED
        case fAILED
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "PENDING": .pENDING
                case "SUCCEEDED": .sUCCEEDED
                case "FAILED": .fAILED
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pENDING: "PENDING"
            case .sUCCEEDED: "SUCCEEDED"
            case .fAILED: "FAILED"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V3.Memories.Add.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: Mem0.API.V3.Memories.Add.Reply.Create.Results.Data?
        public var event: String?

        public init(id: String? = nil, data: Mem0.API.V3.Memories.Add.Reply.Create.Results.Data? = nil, event: String? = nil) {
            self.id = id
            self.data = data
            self.event = event
        }
    }
}
