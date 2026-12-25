public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var projects: Mem0Contracts.API.Api.V1.Webhooks.Projects { get }
            func replace(webhookId: String, _ request: Mem0Contracts.API.Api.V1.Webhooks.Request.Replace) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Reply.Replace
            func delete(webhookId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/webhooks"
        \.webhookId
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Webhooks.Request.Replace.self)
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/webhooks"
        \.webhookId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var url: String?
        public var eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Request.Replace.EventTypes]?

        public init(name: String? = nil, url: String? = nil, eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Request.Replace.EventTypes]? = nil) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Request.Replace.EventTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "memory_add": .memoryAdd
            case "memory_update": .memoryUpdate
            case "memory_delete": .memoryDelete
            case "memory_categorize": .memoryCategorize
            case "ingest_job_completed": .ingestJobCompleted
            case "ingest_job_partially_completed": .ingestJobPartiallyCompleted
            case "ingest_job_failed": .ingestJobFailed
            case "ingest_job_cancelled": .ingestJobCancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memoryAdd: "memory_add"
        case .memoryUpdate: "memory_update"
        case .memoryDelete: "memory_delete"
        case .memoryCategorize: "memory_categorize"
        case .ingestJobCompleted: "ingest_job_completed"
        case .ingestJobPartiallyCompleted: "ingest_job_partially_completed"
        case .ingestJobFailed: "ingest_job_failed"
        case .ingestJobCancelled: "ingest_job_cancelled"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Request.Replace {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memoryAdd
        case memoryUpdate
        case memoryDelete
        case memoryCategorize
        case ingestJobCompleted
        case ingestJobPartiallyCompleted
        case ingestJobFailed
        case ingestJobCancelled
        case other(String)
    }
}
