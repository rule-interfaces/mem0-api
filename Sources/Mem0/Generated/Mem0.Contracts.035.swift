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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(orgId: String, projectId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get
            func update(
                orgId: String,
                projectId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "dream/config"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "dream/config"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var reflectionEnabled: Bool?
        public var reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.ReflectionMode?

        public init(reflectionEnabled: Bool? = nil, reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.ReflectionMode? = nil) {
            self.reflectionEnabled = reflectionEnabled
            self.reflectionMode = reflectionMode
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var config: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config?
        public var entitlements: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Entitlements?

        public init(
            config: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config? = nil,
            entitlements: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Entitlements? = nil
        ) {
            self.config = config
            self.entitlements = entitlements
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config?
        public var entitlements: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Entitlements?

        public init(
            config: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config? = nil,
            entitlements: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Entitlements? = nil
        ) {
            self.config = config
            self.entitlements = entitlements
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config.ReflectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "batch": .batch
            case "direct": .direct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batch: "batch"
        case .direct: "direct"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config {
    public enum ReflectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batch
        case direct
        case other(String)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Entitlements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var entitled: Bool?
        public var killed: Bool?
        public var enabled: Bool?

        public init(entitled: Bool? = nil, killed: Bool? = nil, enabled: Bool? = nil) {
            self.entitled = entitled
            self.killed = killed
            self.enabled = enabled
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var reflectionEnabled: Bool?
        public var reflectionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config.ReflectionMode?

        public init(
            reflectionEnabled: Bool? = nil,
            reflectionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Config.ReflectionMode? = nil
        ) {
            self.reflectionEnabled = reflectionEnabled
            self.reflectionEnabledAt = reflectionEnabledAt
            self.reflectionMode = reflectionMode
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var plan: String?
        public var reflectionIntervalDays: Int64?
        public var features: [String: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Entitlements.Features]?

        public init(
            plan: String? = nil,
            reflectionIntervalDays: Int64? = nil,
            features: [String: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Get.Entitlements.Features]? = nil
        ) {
            self.plan = plan
            self.reflectionIntervalDays = reflectionIntervalDays
            self.features = features
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update.ReflectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "batch": .batch
            case "direct": .direct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batch: "batch"
        case .direct: "direct"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Request.Update {
    public enum ReflectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batch
        case direct
        case other(String)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config.ReflectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "batch": .batch
            case "direct": .direct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batch: "batch"
        case .direct: "direct"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config {
    public enum ReflectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batch
        case direct
        case other(String)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Entitlements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var entitled: Bool?
        public var killed: Bool?
        public var enabled: Bool?

        public init(entitled: Bool? = nil, killed: Bool? = nil, enabled: Bool? = nil) {
            self.entitled = entitled
            self.killed = killed
            self.enabled = enabled
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var reflectionEnabled: Bool?
        public var reflectionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config.ReflectionMode?

        public init(
            reflectionEnabled: Bool? = nil,
            reflectionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reflectionMode: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Config.ReflectionMode? = nil
        ) {
            self.reflectionEnabled = reflectionEnabled
            self.reflectionEnabledAt = reflectionEnabledAt
            self.reflectionMode = reflectionMode
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var plan: String?
        public var reflectionIntervalDays: Int64?
        public var features: [String: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Entitlements.Features]?

        public init(
            plan: String? = nil,
            reflectionIntervalDays: Int64? = nil,
            features: [String: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Reply.Update.Entitlements.Features]? = nil
        ) {
            self.plan = plan
            self.reflectionIntervalDays = reflectionIntervalDays
            self.features = features
        }
    }
}
