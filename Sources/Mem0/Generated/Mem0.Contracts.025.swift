public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V2.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Settings.Reply.Get
            func create(_ request: Mem0Contracts.API.V2.Profiles.Settings.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Settings.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings: HTTP.Interface {}

extension Mem0Contracts.API.V2.Profiles.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/profiles/settings"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/profiles/settings"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V2.Profiles.Settings.Request.Create.self)
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings {
    public enum Request {}
}

extension Mem0Contracts.API.V2.Profiles.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var entities: Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities?

        public init(enabled: Bool? = nil, entities: Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities? = nil) {
            self.enabled = enabled
            self.entities = entities
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings {
    public enum Reply {}
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var entities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Entities?
        public var capabilities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Capabilities?

        public init(
            enabled: Bool? = nil,
            entities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Entities? = nil,
            capabilities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Capabilities? = nil
        ) {
            self.enabled = enabled
            self.entities = entities
            self.capabilities = capabilities
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var entities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Entities?
        public var capabilities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Capabilities?

        public init(
            enabled: Bool? = nil,
            entities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Entities? = nil,
            capabilities: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Capabilities? = nil
        ) {
            self.enabled = enabled
            self.entities = entities
            self.capabilities = capabilities
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?
        public var customInstructions: String?

        public init(schema: JSON? = nil, customInstructions: String? = nil) {
            self.schema = schema
            self.customInstructions = customInstructions
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var user: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Entities.User?

        public init(user: Mem0Contracts.API.V2.Profiles.Settings.Reply.Get.Entities.User? = nil) {
            self.user = user
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var jobs: Bool?
        public var estimates: Bool?
        public var samples: Bool?
        public var fullRebuild: Bool?

        public init(jobs: Bool? = nil, estimates: Bool? = nil, samples: Bool? = nil, fullRebuild: Bool? = nil) {
            self.jobs = jobs
            self.estimates = estimates
            self.samples = samples
            self.fullRebuild = fullRebuild
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?
        public var customInstructions: String?

        public init(schema: JSON? = nil, customInstructions: String? = nil) {
            self.schema = schema
            self.customInstructions = customInstructions
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var user: Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities.User?

        public init(user: Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities.User? = nil) {
            self.user = user
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?
        public var customInstructions: String?

        public init(schema: JSON? = nil, customInstructions: String? = nil) {
            self.schema = schema
            self.customInstructions = customInstructions
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var user: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Entities.User?

        public init(user: Mem0Contracts.API.V2.Profiles.Settings.Reply.Create.Entities.User? = nil) {
            self.user = user
        }
    }
}

extension Mem0Contracts.API.V2.Profiles.Settings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var jobs: Bool?
        public var estimates: Bool?
        public var samples: Bool?
        public var fullRebuild: Bool?

        public init(jobs: Bool? = nil, estimates: Bool? = nil, samples: Bool? = nil, fullRebuild: Bool? = nil) {
            self.jobs = jobs
            self.estimates = estimates
            self.samples = samples
            self.fullRebuild = fullRebuild
        }
    }
}
