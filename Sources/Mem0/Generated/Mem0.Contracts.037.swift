public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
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
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func get(
                orgId: String,
                projectId: String,
                _ query: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Request.GetQuery
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "dream/activity"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Request.GetQuery.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results]?
        public var nextCursor: String?

        public init(results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results]? = nil, nextCursor: String? = nil) {
            self.results = results
            self.nextCursor = nextCursor
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.Transition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merged": .merged
            case "superseded": .superseded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merged: "merged"
        case .superseded: "superseded"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results {
    public enum Transition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merged
        case superseded
        case other(String)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacedBy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var text: String?

        public init(id: String? = nil, text: String? = nil) {
            self.id = id
            self.text = text
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var text: String?

        public init(id: String? = nil, text: String? = nil) {
            self.id = id
            self.text = text
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var memoryId: String?
        public var text: String?
        public var transition: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.Transition?
        public var at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var replacedBy: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.ReplacedBy?
        public var sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.Sources]?

        public init(
            memoryId: String? = nil,
            text: String? = nil,
            transition: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.Transition? = nil,
            at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            replacedBy: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.ReplacedBy? = nil,
            sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Reply.Get.Results.Sources]? = nil
        ) {
            self.memoryId = memoryId
            self.text = text
            self.transition = transition
            self.at = at
            self.replacedBy = replacedBy
            self.sources = sources
        }
    }
}
