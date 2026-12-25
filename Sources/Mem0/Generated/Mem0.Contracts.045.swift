public import Coder
public import HTTP
import HTTP_Router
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

extension Mem0Contracts.API.Api.V1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var members: Mem0Contracts.API.Api.V1.Orgs.Organizations.Members { get }
            var projects: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects { get }
            func list() async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.List]
            func create(_ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Create
            func get(orgId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get
            func delete(orgId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/organizations"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Request.Create.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var orgId: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.List.Members]?
        public var isDefault: Bool?
        public var byokEnabled: Bool?
        public var invitations: [JSON]?
        public var ownerPricingPlan: String?
        public var isOwner: Bool?
        public var userRole: String?

        public init(
            orgId: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.List.Members]? = nil,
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var orgId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(message: String? = nil, orgId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.message = message
            self.orgId = orgId
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var orgId: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get.Members]?
        public var isDefault: Bool?
        public var byokEnabled: Bool?
        public var invitations: [JSON]?
        public var ownerPricingPlan: String?
        public var isOwner: Bool?
        public var userRole: String?

        public init(
            orgId: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get.Members]? = nil,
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.List {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Reply.Get {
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
