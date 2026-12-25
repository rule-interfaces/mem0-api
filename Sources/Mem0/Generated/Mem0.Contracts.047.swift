public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply.List]
            func create(projectId: String, _ request: Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply.Create
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/webhooks/projects"
        \.projectId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/projects"
        \.projectId
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create.self)
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create.EventTypes]
        public var isActive: Bool?
        public var projectId: String?

        public init(name: String, url: String, eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create.EventTypes], isActive: Bool? = nil, projectId: String? = nil) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.isActive = isActive
            self.projectId = projectId
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhookId: String?
        public var name: String?
        public var url: String?
        public var eventTypes: [String]?
        public var owner: String?
        public var isActive: Bool?
        public var project: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            webhookId: String? = nil,
            name: String? = nil,
            url: String? = nil,
            eventTypes: [String]? = nil,
            owner: String? = nil,
            isActive: Bool? = nil,
            project: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.webhookId = webhookId
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.owner = owner
            self.isActive = isActive
            self.project = project
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var webhookId: String?
        public var name: String?
        public var url: String?
        public var eventTypes: [String]?
        public var owner: String?
        public var isActive: Bool?
        public var project: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            webhookId: String? = nil,
            name: String? = nil,
            url: String? = nil,
            eventTypes: [String]? = nil,
            owner: String? = nil,
            isActive: Bool? = nil,
            project: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.webhookId = webhookId
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.owner = owner
            self.isActive = isActive
            self.project = project
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create.EventTypes {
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

extension Mem0Contracts.API.Api.V1.Webhooks.Projects.Request.Create {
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
