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
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var memories: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories { get }
            func get(
                orgId: String,
                projectId: String,
                _ query: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Request.GetQuery
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "dream/runs"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Request.GetQuery.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Request {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results]?
        public var nextCursor: String?

        public init(results: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results]? = nil, nextCursor: String? = nil) {
            self.results = results
            self.nextCursor = nextCursor
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Synthesized {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Synthesized: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var text: String?
        public var sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Synthesized.Sources]?

        public init(id: String? = nil, text: String? = nil, sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Synthesized.Sources]? = nil) {
            self.id = id
            self.text = text
            self.sources = sources
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results {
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

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var runId: String?
        public var at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var count: Int64?
        public var synthesized: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Synthesized]?
        public var hasMore: Bool?
        public var memCursor: String?
        public var sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Sources]?

        public init(
            runId: String? = nil,
            at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            count: Int64? = nil,
            synthesized: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Synthesized]? = nil,
            hasMore: Bool? = nil,
            memCursor: String? = nil,
            sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Reply.Get.Results.Sources]? = nil
        ) {
            self.runId = runId
            self.at = at
            self.count = count
            self.synthesized = synthesized
            self.hasMore = hasMore
            self.memCursor = memCursor
            self.sources = sources
        }
    }
}
