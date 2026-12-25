public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var search: Mem0.API.V2.Memories.Search { get }
            func create(_ request: Mem0.API.V2.Memories.Request.Create) async throws(Mem0.Failure) -> [Mem0.API.V2.Memories.Reply.Create]
        }
    }
}

extension Mem0.API.V2.Memories: HTTP.Interface {}

extension Mem0.API.V2.Memories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/memories"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V2.Memories.Request.Create.self)
    }
}

extension Mem0.API.V2.Memories {
    public enum Request {}
}

extension Mem0.API.V2.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: Mem0.API.V2.Memories.Request.Create.Filters
        public var fields: [String]?
        public var page: Int64?
        public var pageSize: Int64?
        public var orgId: String?
        public var projectId: String?

        public init(filters: Mem0.API.V2.Memories.Request.Create.Filters, fields: [String]? = nil, page: Int64? = nil, pageSize: Int64? = nil, orgId: String? = nil, projectId: String? = nil) {
            self.filters = filters
            self.fields = fields
            self.page = page
            self.pageSize = pageSize
            self.orgId = orgId
            self.projectId = projectId
        }
    }
}

extension Mem0.API.V2.Memories {
    public enum Reply {}
}

extension Mem0.API.V2.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memory: String
        public var createdAt: String
        public var updatedAt: String
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var expirationDate: String?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?

        public init(
            id: String,
            memory: String,
            createdAt: String,
            updatedAt: String,
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            expirationDate: String? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.sessionId = sessionId
            self.metadata = metadata
            self.categories = categories
            self.expirationDate = expirationDate
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
        }
    }
}

extension Mem0.API.V2.Memories.Request.Create.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keywords: Hashable, Sendable, JSON.Coded {
        public var contains: String?
        public var icontains: String?

        public init(contains: String? = nil, icontains: String? = nil) {
            self.contains = contains
            self.icontains = icontains
        }
    }
}

extension Mem0.API.V2.Memories.Request.Create.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var `in`: [String]?

        public init(in: [String]? = nil) {
            self.`in` = `in`
        }
    }
}

extension Mem0.API.V2.Memories.Request.Create.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Additional: Hashable, Sendable, JSON.Coded {
        public var `in`: [JSON]?
        public var gte: String?
        public var lte: String?
        public var gt: String?
        public var lt: String?
        public var ne: String?
        public var contains: String?
        public var icontains: String?

        public init(in: [JSON]? = nil, gte: String? = nil, lte: String? = nil, gt: String? = nil, lt: String? = nil, ne: String? = nil, contains: String? = nil, icontains: String? = nil) {
            self.`in` = `in`
            self.gte = gte
            self.lte = lte
            self.gt = gt
            self.lt = lt
            self.ne = ne
            self.contains = contains
            self.icontains = icontains
        }
    }
}

extension Mem0.API.V2.Memories.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var runId: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var keywords: Mem0.API.V2.Memories.Request.Create.Filters.Keywords?
        public var categories: Mem0.API.V2.Memories.Request.Create.Filters.Categories?
        public var metadata: JSON?
        @Rest
        public var additional: [String: Mem0.API.V2.Memories.Request.Create.Filters.Additional]

        public init(
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            runId: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            keywords: Mem0.API.V2.Memories.Request.Create.Filters.Keywords? = nil,
            categories: Mem0.API.V2.Memories.Request.Create.Filters.Categories? = nil,
            metadata: JSON? = nil,
            additional: [String: Mem0.API.V2.Memories.Request.Create.Filters.Additional] = [:]
        ) {
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.runId = runId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.keywords = keywords
            self.categories = categories
            self.metadata = metadata
            self.additional = additional
        }
    }
}
