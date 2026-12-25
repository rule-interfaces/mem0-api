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

extension Mem0.API.V2.Profiles {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Mem0.API.V2.Profiles.Jobs.Request.CreateHeaders,
                _ request: Mem0.API.V2.Profiles.Jobs.Request.Create
            ) async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Jobs.Reply.Create
            func get(jobId: String) async throws(Mem0.Failure) -> Mem0.API.V2.Profiles.Jobs.Reply.Get
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs: HTTP.Interface {}

extension Mem0.API.V2.Profiles.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/profiles/jobs"
        HTTP.Segment("")
        HTTP.Header.record(Mem0.API.V2.Profiles.Jobs.Request.CreateHeaders.self)
        HTTP.Body.json(Mem0.API.V2.Profiles.Jobs.Request.Create.self)
    }
}

extension Mem0.API.V2.Profiles.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/profiles/jobs"
        \.jobId
        HTTP.Segment("")
    }
}

extension Mem0.API.V2.Profiles.Jobs {
    public enum Request {}
}

extension Mem0.API.V2.Profiles.Jobs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["Idempotency-Key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("Idempotency-Key")
            public var idempotencyKey: String

            public init(idempotencyKey: String) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operation: Mem0.API.V2.Profiles.Jobs.Request.Create.Operation
        public var entityType: String
        public var entityId: String?
        public var limit: Int64?

        public init(operation: Mem0.API.V2.Profiles.Jobs.Request.Create.Operation, entityType: String, entityId: String? = nil, limit: Int64? = nil) {
            self.operation = operation
            self.entityType = entityType
            self.entityId = entityId
            self.limit = limit
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs {
    public enum Reply {}
}

extension Mem0.API.V2.Profiles.Jobs.Reply {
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

extension Mem0.API.V2.Profiles.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var job: Mem0.API.V2.Profiles.Jobs.Reply.Get.Job?

        public init(job: Mem0.API.V2.Profiles.Jobs.Reply.Get.Job? = nil) {
            self.job = job
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs.Request.Create {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sample
        case trigger
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sample": .sample
                case "trigger": .trigger
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sample: "sample"
            case .trigger: "trigger"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs.Reply.Get.Job {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case qUEUED
        case rUNNING
        case sUCCEEDED
        case pARTIALLYSUCCEEDED
        case fAILED
        case cANCELLED
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "QUEUED": .qUEUED
                case "RUNNING": .rUNNING
                case "SUCCEEDED": .sUCCEEDED
                case "PARTIALLY_SUCCEEDED": .pARTIALLYSUCCEEDED
                case "FAILED": .fAILED
                case "CANCELLED": .cANCELLED
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .qUEUED: "QUEUED"
            case .rUNNING: "RUNNING"
            case .sUCCEEDED: "SUCCEEDED"
            case .pARTIALLYSUCCEEDED: "PARTIALLY_SUCCEEDED"
            case .fAILED: "FAILED"
            case .cANCELLED: "CANCELLED"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V2.Profiles.Jobs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var operation: String?
        public var entityType: String?
        public var status: Mem0.API.V2.Profiles.Jobs.Reply.Get.Job.Status?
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
            status: Mem0.API.V2.Profiles.Jobs.Reply.Get.Job.Status? = nil,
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
