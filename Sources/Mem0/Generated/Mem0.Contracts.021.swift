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

extension Mem0Contracts.API.V2.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(entityType: String, entityId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Entities.Profile.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V2.Entities.Profile: HTTP.Interface {}

extension Mem0Contracts.API.V2.Entities.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/entities"
        \.entityType
        \.entityId
        "profile"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V2.Entities.Profile {
    public enum Reply {}
}

extension Mem0Contracts.API.V2.Entities.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var profile: JSON?
        public var status: Mem0Contracts.API.V2.Entities.Profile.Reply.Get.Status?
        public var entityType: String?
        public var entityId: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var generationCount: Int64?

        public init(
            profile: JSON? = nil,
            status: Mem0Contracts.API.V2.Entities.Profile.Reply.Get.Status? = nil,
            entityType: String? = nil,
            entityId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            generationCount: Int64? = nil
        ) {
            self.profile = profile
            self.status = status
            self.entityType = entityType
            self.entityId = entityId
            self.updatedAt = updatedAt
            self.generationCount = generationCount
        }
    }
}

extension Mem0Contracts.API.V2.Entities.Profile.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "pending": .pending
            case "failed": .failed
            case "not_enabled": .notEnabled
            case "insufficient_data": .insufficientData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .pending: "pending"
        case .failed: "failed"
        case .notEnabled: "not_enabled"
        case .insufficientData: "insufficient_data"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V2.Entities.Profile.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case pending
        case failed
        case notEnabled
        case insufficientData
        case other(String)
    }
}
