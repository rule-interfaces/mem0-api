public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var add: Mem0.API.V3.Memories.Add { get }
            var search: Mem0.API.V3.Memories.Search { get }
            func create(_ query: Mem0.API.V3.Memories.Request.CreateQuery, _ request: Mem0.API.V3.Memories.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V3.Memories.Reply.Create
        }
    }
}

extension Mem0.API.V3.Memories: HTTP.Interface {}

extension Mem0.API.V3.Memories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/memories"
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V3.Memories.Request.CreateQuery.self)
        HTTP.Body.json(Mem0.API.V3.Memories.Request.Create.self)
    }
}

extension Mem0.API.V3.Memories {
    public enum Request {}
}

extension Mem0.API.V3.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension Mem0.API.V3.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: JSON
        public var showExpired: Bool?
        public var startDate: String?
        public var endDate: String?
        public var categories: [String]?
        public var fields: [String]?
        public var keywords: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            filters: JSON,
            showExpired: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            categories: [String]? = nil,
            fields: [String]? = nil,
            keywords: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.filters = filters
            self.showExpired = showExpired
            self.startDate = startDate
            self.endDate = endDate
            self.categories = categories
            self.fields = fields
            self.keywords = keywords
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension Mem0.API.V3.Memories {
    public enum Reply {}
}

extension Mem0.API.V3.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V3.Memories.Reply.Create.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0.API.V3.Memories.Reply.Create.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0.API.V3.Memories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memory: String
        public var createdAt: String
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var expirationDate: String?
        public var updatedAt: String?

        public init(
            id: String,
            memory: String,
            createdAt: String,
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            expirationDate: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.sessionId = sessionId
            self.metadata = metadata
            self.categories = categories
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
            self.expirationDate = expirationDate
            self.updatedAt = updatedAt
        }
    }
}
