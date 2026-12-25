public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var add: Mem0Contracts.API.V3.Memories.Add { get }
            var search: Mem0Contracts.API.V3.Memories.Search { get }
            func create(
                _ query: Mem0Contracts.API.V3.Memories.Request.CreateQuery,
                _ request: Mem0Contracts.API.V3.Memories.Request.Create
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V3.Memories: HTTP.Interface {}

extension Mem0Contracts.API.V3.Memories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/memories"
        HTTP.Segment("")
        HTTP.Query.form(Mem0Contracts.API.V3.Memories.Request.CreateQuery.self)
        HTTP.Body.json(Mem0Contracts.API.V3.Memories.Request.Create.self)
    }
}

extension Mem0Contracts.API.V3.Memories {
    public enum Request {}
}

extension Mem0Contracts.API.V3.Memories.Request {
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

extension Mem0Contracts.API.V3.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: JSON
        public var showExpired: Bool?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var categories: [String]?
        public var fields: [String]?
        public var keywords: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            filters: JSON,
            showExpired: Bool? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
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

extension Mem0Contracts.API.V3.Memories {
    public enum Reply {}
}

extension Mem0Contracts.API.V3.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0Contracts.API.V3.Memories.Reply.Create.Results]
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            count: Int64,
            results: [Mem0Contracts.API.V3.Memories.Reply.Create.Results],
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            previous: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memory: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memory: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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
