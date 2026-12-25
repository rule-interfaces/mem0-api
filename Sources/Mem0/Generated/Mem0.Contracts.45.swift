public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.Api.V1.Orgs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var members: Mem0.API.Api.V1.Orgs.Organizations.Members { get }
            var projects: Mem0.API.Api.V1.Orgs.Organizations.Projects { get }
            func list() async throws(Mem0.Failure) -> [Mem0.API.Api.V1.Orgs.Organizations.Reply.List]
            func create(_ request: Mem0.API.Api.V1.Orgs.Organizations.Request.Create) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Create
            func get(orgId: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Get
            func delete(orgId: String) async throws(Mem0.Failure) -> Mem0.API.Api.V1.Orgs.Organizations.Reply.Delete
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations: HTTP.Interface {}

extension Mem0.API.Api.V1.Orgs.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        HTTP.Segment("")
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/organizations"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.Api.V1.Orgs.Organizations.Request.Create.self)
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment("")
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment("")
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations {
    public enum Request {}
}

extension Mem0.API.Api.V1.Orgs.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations {
    public enum Reply {}
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var orgId: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var members: [Mem0.API.Api.V1.Orgs.Organizations.Reply.List.Members]?
        public var isDefault: Bool?
        public var byokEnabled: Bool?
        public var invitations: [JSON]?
        public var ownerPricingPlan: String?
        public var isOwner: Bool?
        public var userRole: String?

        public init(
            orgId: String? = nil,
            name: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            members: [Mem0.API.Api.V1.Orgs.Organizations.Reply.List.Members]? = nil,
            isDefault: Bool? = nil,
            byokEnabled: Bool? = nil,
            invitations: [JSON]? = nil,
            ownerPricingPlan: String? = nil,
            isOwner: Bool? = nil,
            userRole: String? = nil
        ) {
            self.orgId = orgId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.members = members
            self.isDefault = isDefault
            self.byokEnabled = byokEnabled
            self.invitations = invitations
            self.ownerPricingPlan = ownerPricingPlan
            self.isOwner = isOwner
            self.userRole = userRole
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var orgId: String?

        public init(message: String? = nil, orgId: String? = nil) {
            self.message = message
            self.orgId = orgId
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var orgId: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var members: [Mem0.API.Api.V1.Orgs.Organizations.Reply.Get.Members]?
        public var isDefault: Bool?
        public var byokEnabled: Bool?
        public var invitations: [JSON]?
        public var ownerPricingPlan: String?
        public var isOwner: Bool?
        public var userRole: String?

        public init(
            orgId: String? = nil,
            name: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            members: [Mem0.API.Api.V1.Orgs.Organizations.Reply.Get.Members]? = nil,
            isDefault: Bool? = nil,
            byokEnabled: Bool? = nil,
            invitations: [JSON]? = nil,
            ownerPricingPlan: String? = nil,
            isOwner: Bool? = nil,
            userRole: String? = nil
        ) {
            self.orgId = orgId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.members = members
            self.isDefault = isDefault
            self.byokEnabled = byokEnabled
            self.invitations = invitations
            self.ownerPricingPlan = ownerPricingPlan
            self.isOwner = isOwner
            self.userRole = userRole
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var role: String?
        public var email: String?

        public init(username: String? = nil, role: String? = nil, email: String? = nil) {
            self.username = username
            self.role = role
            self.email = email
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var role: String?
        public var email: String?

        public init(username: String? = nil, role: String? = nil, email: String? = nil) {
            self.username = username
            self.role = role
            self.email = email
        }
    }
}
