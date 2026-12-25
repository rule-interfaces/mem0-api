public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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

extension Mem0Contracts.API.V1.Memories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Memories.Search.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Memories.Search.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Search: HTTP.Interface {}

extension Mem0Contracts.API.V1.Memories.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/memories/search"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Memories.Search.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Memories.Search {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Memories.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var agentId: String?
        public var userId: String?
        public var appId: String?
        public var runId: String?
        public var metadata: JSON?
        public var topK: Int64?
        public var fields: [String]?
        public var rerank: Bool?
        public var keywordSearch: Bool?
        public var outputFormat: String?
        public var orgId: String?
        public var projectId: String?
        public var filterMemories: Bool?
        public var categories: [String]?
        public var onlyMetadataBasedSearch: Bool?

        public init(
            query: String,
            agentId: String? = nil,
            userId: String? = nil,
            appId: String? = nil,
            runId: String? = nil,
            metadata: JSON? = nil,
            topK: Int64? = nil,
            fields: [String]? = nil,
            rerank: Bool? = nil,
            keywordSearch: Bool? = nil,
            outputFormat: String? = nil,
            orgId: String? = nil,
            projectId: String? = nil,
            filterMemories: Bool? = nil,
            categories: [String]? = nil,
            onlyMetadataBasedSearch: Bool? = nil
        ) {
            self.query = query
            self.agentId = agentId
            self.userId = userId
            self.appId = appId
            self.runId = runId
            self.metadata = metadata
            self.topK = topK
            self.fields = fields
            self.rerank = rerank
            self.keywordSearch = keywordSearch
            self.outputFormat = outputFormat
            self.orgId = orgId
            self.projectId = projectId
            self.filterMemories = filterMemories
            self.categories = categories
            self.onlyMetadataBasedSearch = onlyMetadataBasedSearch
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Search {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Memories.Search.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case list([Mem0Contracts.API.V1.Memories.Search.Reply.Create.List])
        indirect case object(Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object)
        case other(JSON)
    }
}

extension Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memory: String
        public var userId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var score: Double?
        public var metadata: JSON?
        public var categories: [String]?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memory: String,
            userId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            score: Double? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.memory = memory
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.score = score
            self.metadata = metadata
            self.categories = categories
            self.expirationDate = expirationDate
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Search.Reply.Create {
    public static var coder: Mem0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Mem0.has(json, ["results", "relations"]) { return .object(try Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Mem0Contracts.API.V1.Memories.Search.Reply.Create.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Mem0Contracts.API.V1.Memories.Search.Reply.Create.List.coder).json(value)
                case .object(let value): try Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mem0Contracts.API.V1.Memories.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memory: String
        public var userId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var score: Double?
        public var metadata: JSON?
        public var categories: [String]?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memory: String,
            userId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            score: Double? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.memory = memory
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.score = score
            self.metadata = metadata
            self.categories = categories
            self.expirationDate = expirationDate
        }
    }
}

extension Mem0Contracts.API.V1.Memories.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object.Results]
        public var relations: [JSON]

        public init(results: [Mem0Contracts.API.V1.Memories.Search.Reply.Create.Object.Results], relations: [JSON]) {
            self.results = results
            self.relations = relations
        }
    }
}
