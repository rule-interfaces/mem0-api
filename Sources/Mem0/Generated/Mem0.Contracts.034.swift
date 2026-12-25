public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(orgId: String, projectId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get
            func create(
                orgId: String,
                projectId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Create
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Create
            func replace(
                orgId: String,
                projectId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Replace
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Replace
            func delete(
                orgId: String,
                projectId: String,
                _ query: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.DeleteQuery
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "members"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "members"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Create.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "members"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.Replace.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "members"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request.DeleteQuery.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get.Members]?

        public init(members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get.Members]? = nil) {
            self.members = members
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var role: String?

        public init(username: String? = nil, role: String? = nil) {
            self.username = username
            self.role = role
        }
    }
}
