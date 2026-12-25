public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mem0.Failure) -> Mem0.API.V1.Events.Reply.Get
        }
    }
}

extension Mem0.API.V1.Events: HTTP.Interface {}

extension Mem0.API.V1.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        HTTP.Segment("")
    }
}

extension Mem0.API.V1.Events {
    public enum Reply {}
}

extension Mem0.API.V1.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V1.Events.Reply.Get.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0.API.V1.Events.Reply.Get.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0.API.V1.Events.Reply.Get.Results {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pENDING
        case rUNNING
        case fAILED
        case sUCCEEDED
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "PENDING": .pENDING
                case "RUNNING": .rUNNING
                case "FAILED": .fAILED
                case "SUCCEEDED": .sUCCEEDED
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pENDING: "PENDING"
            case .rUNNING: "RUNNING"
            case .fAILED: "FAILED"
            case .sUCCEEDED: "SUCCEEDED"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V1.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var eventType: String?
        public var status: Mem0.API.V1.Events.Reply.Get.Results.Status?
        public var payload: JSON?
        public var metadata: JSON?
        public var results: [JSON]?
        public var createdAt: String?
        public var updatedAt: String?
        public var startedAt: String?
        public var completedAt: String?
        public var latency: Double?

        public init(
            id: String? = nil,
            eventType: String? = nil,
            status: Mem0.API.V1.Events.Reply.Get.Results.Status? = nil,
            payload: JSON? = nil,
            metadata: JSON? = nil,
            results: [JSON]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            startedAt: String? = nil,
            completedAt: String? = nil,
            latency: Double? = nil
        ) {
            self.id = id
            self.eventType = eventType
            self.status = status
            self.payload = payload
            self.metadata = metadata
            self.results = results
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.latency = latency
        }
    }
}
