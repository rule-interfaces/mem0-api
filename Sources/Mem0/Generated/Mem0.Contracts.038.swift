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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            func get(
                orgId: String,
                projectId: String,
                runId: String,
                _ query: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Request.GetQuery
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment.Value<String>(after: "projects")
        "dream/runs"
        \.runId
        "memories"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Request.GetQuery.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Request {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get.Results]?
        public var nextCursor: String?

        public init(results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get.Results]? = nil, nextCursor: String? = nil) {
            self.results = results
            self.nextCursor = nextCursor
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get.Results {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var text: String?
        public var sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get.Results.Sources]?

        public init(id: String? = nil, text: String? = nil, sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Reply.Get.Results.Sources]? = nil) {
            self.id = id
            self.text = text
            self.sources = sources
        }
    }
}
