public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            func get(eventId: String) async throws(Mem0.Failure) -> Mem0.API.V1.Event.Reply.Get
        }
    }
}

extension Mem0.API.V1.Event: HTTP.Interface {}

extension Mem0.API.V1.Event.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/event"
        \.eventId
        HTTP.Segment("")
    }
}

extension Mem0.API.V1.Event {
    public enum Reply {}
}

extension Mem0.API.V1.Event.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var eventType: String?
        public var status: Mem0.API.V1.Event.Reply.Get.Status?
        public var payload: JSON?
        public var metadata: JSON?
        public var results: [JSON]?
        public var createdAt: String?
        public var updatedAt: String?
        public var startedAt: String?
        public var completedAt: String?
        public var latency: Double?
        public var graphStatus: String?
        public var error: String?

        public init(
            id: String? = nil,
            eventType: String? = nil,
            status: Mem0.API.V1.Event.Reply.Get.Status? = nil,
            payload: JSON? = nil,
            metadata: JSON? = nil,
            results: [JSON]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            startedAt: String? = nil,
            completedAt: String? = nil,
            latency: Double? = nil,
            graphStatus: String? = nil,
            error: String? = nil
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
            self.graphStatus = graphStatus
            self.error = error
        }
    }
}

extension Mem0.API.V1.Event.Reply.Get {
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
