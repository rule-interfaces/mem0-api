import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V2.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders,
                _ request: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Create
            func get(jobId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs: HTTP.Interface {}

extension Mem0Contracts.API.V2.Profiles.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/profiles/jobs"
        HTTP.Segment("")
        HTTP.Header.record(Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders.self)
        HTTP.Body.json(Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.self)
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/profiles/jobs"
        \.jobId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs {
    public enum Request {}
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operation: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.Operation
        public let entityType: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.EntityType
        public var entityId: String?
        public var limit: Int64?

        public init(operation: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.Operation, entityId: String? = nil, limit: Int64? = nil) {
            self.operation = operation
            self.entityId = entityId
            self.limit = limit
            self.entityType = .user
        }

        private init(
            operation: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.Operation,
            entityType: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.EntityType,
            entityId: String?,
            limit: Int64?
        ) {
            self.operation = operation
            self.entityType = entityType
            self.entityId = entityId
            self.limit = limit
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs {
    public enum Reply {}
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var jobId: String?
        public var status: String?
        public var statusUrl: String?
        public var operation: String?
        public var entityType: String?
        public var entityCountReserved: Int64?
        public var eventId: String?
        public var replayed: Bool?
        public var sampled: Int64?
        public var entityIds: [String]?

        public init(
            jobId: String? = nil,
            status: String? = nil,
            statusUrl: String? = nil,
            operation: String? = nil,
            entityType: String? = nil,
            entityCountReserved: Int64? = nil,
            eventId: String? = nil,
            replayed: Bool? = nil,
            sampled: Int64? = nil,
            entityIds: [String]? = nil
        ) {
            self.jobId = jobId
            self.status = status
            self.statusUrl = statusUrl
            self.operation = operation
            self.entityType = entityType
            self.entityCountReserved = entityCountReserved
            self.eventId = eventId
            self.replayed = replayed
            self.sampled = sampled
            self.entityIds = entityIds
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var job: Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job?

        public init(job: Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job? = nil) {
            self.job = job
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sample": .sample
            case "trigger": .trigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sample: "sample"
        case .trigger: "trigger"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.Create.EntityType {
    public var description: String { rawValue }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.Create {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sample
        case trigger
        case other(String)
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Request.Create {
    public enum EntityType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "PARTIALLY_SUCCEEDED": .partiallySucceeded
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .partiallySucceeded: "PARTIALLY_SUCCEEDED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case succeeded
        case partiallySucceeded
        case failed
        case cancelled
        case other(String)
    }
}

extension Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var operation: String?
        public var entityType: String?
        public var status: Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job.Status?
        public var total: Int64?
        public var enumerationComplete: Bool?
        public var completed: Int64?
        public var succeeded: Int64?
        public var failed: Int64?
        public var skipped: Int64?

        public init(
            id: String? = nil,
            operation: String? = nil,
            entityType: String? = nil,
            status: Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get.Job.Status? = nil,
            total: Int64? = nil,
            enumerationComplete: Bool? = nil,
            completed: Int64? = nil,
            succeeded: Int64? = nil,
            failed: Int64? = nil,
            skipped: Int64? = nil
        ) {
            self.id = id
            self.operation = operation
            self.entityType = entityType
            self.status = status
            self.total = total
            self.enumerationComplete = enumerationComplete
            self.completed = completed
            self.succeeded = succeeded
            self.failed = failed
            self.skipped = skipped
        }
    }
}
