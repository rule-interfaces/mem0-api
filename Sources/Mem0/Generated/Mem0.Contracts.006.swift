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

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            func get(eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Event.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V1.Event: HTTP.Interface {}

extension Mem0Contracts.API.V1.Event.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/event"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V1.Event {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Event.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var eventType: String?
        public var status: Mem0Contracts.API.V1.Event.Reply.Get.Status?
        public var payload: JSON?
        public var metadata: JSON?
        public var results: [JSON]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var latency: Double?
        public var graphStatus: String?
        public var error: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            eventType: String? = nil,
            status: Mem0Contracts.API.V1.Event.Reply.Get.Status? = nil,
            payload: JSON? = nil,
            metadata: JSON? = nil,
            results: [JSON]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Mem0Contracts.API.V1.Event.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "RUNNING": .running
            case "FAILED": .failed
            case "SUCCEEDED": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .failed: "FAILED"
        case .succeeded: "SUCCEEDED"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V1.Event.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case failed
        case succeeded
        case other(String)
    }
}
