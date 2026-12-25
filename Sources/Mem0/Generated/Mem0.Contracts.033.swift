public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Orgs.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(orgId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Get
            func create(
                orgId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Create
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Create
            func replace(
                orgId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Replace
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Replace
            func delete(
                orgId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Delete
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "members"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/organizations"
        \.orgId
        "members"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Create.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/orgs/organizations"
        \.orgId
        "members"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Replace.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/organizations"
        \.orgId
        "members"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request.Delete.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: String

        public init(email: String, role: String) {
            self.email = email
            self.role = role
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: String

        public init(email: String, role: String) {
            self.email = email
            self.role = role
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Get.Members]?

        public init(members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Get.Members]? = nil) {
            self.members = members
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var role: String?

        public init(userId: String? = nil, role: String? = nil) {
            self.userId = userId
            self.role = role
        }
    }
}
