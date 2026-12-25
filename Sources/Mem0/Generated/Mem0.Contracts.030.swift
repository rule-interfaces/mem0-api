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

extension Mem0Contracts.API.V3.Memories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V3.Memories.Search.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Search.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Search: HTTP.Interface {}

extension Mem0Contracts.API.V3.Memories.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/memories/search"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V3.Memories.Search.Request.Create.self)
    }
}

extension Mem0Contracts.API.V3.Memories.Search {
    public enum Request {}
}

extension Mem0Contracts.API.V3.Memories.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var filters: JSON
        public var showExpired: Bool?
        public var topK: Int64?
        public var threshold: Double?
        public var rerank: Bool?
        public var referenceDate: Mem0Contracts.API.V3.Memories.Search.Request.Create.ReferenceDate?
        public var fields: [String]?
        public var categories: [String]?
        public var metadata: JSON?

        public init(
            query: String,
            filters: JSON,
            showExpired: Bool? = nil,
            topK: Int64? = nil,
            threshold: Double? = nil,
            rerank: Bool? = nil,
            referenceDate: Mem0Contracts.API.V3.Memories.Search.Request.Create.ReferenceDate? = nil,
            fields: [String]? = nil,
            categories: [String]? = nil,
            metadata: JSON? = nil
        ) {
            self.query = query
            self.filters = filters
            self.showExpired = showExpired
            self.topK = topK
            self.threshold = threshold
            self.rerank = rerank
            self.referenceDate = referenceDate
            self.fields = fields
            self.categories = categories
            self.metadata = metadata
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Search {
    public enum Reply {}
}

extension Mem0Contracts.API.V3.Memories.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0Contracts.API.V3.Memories.Search.Reply.Create.Results]

        public init(results: [Mem0Contracts.API.V3.Memories.Search.Reply.Create.Results]) {
            self.results = results
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Search.Request.Create.ReferenceDate {
    public static var coder: Mem0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mem0Contracts.API.V3.Memories.Search.Request.Create {
    public enum ReferenceDate: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Mem0Contracts.API.V3.Memories.Search.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreBreakdown: Hashable, Sendable, JSON.Coded {
        public var semantic: Double?
        public var bm25: Double?
        public var entity: Double?

        public init(semantic: Double? = nil, bm25: Double? = nil, entity: Double? = nil) {
            self.semantic = semantic
            self.bm25 = bm25
            self.entity = entity
        }
    }
}

extension Mem0Contracts.API.V3.Memories.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memory: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var score: Double?
        public var scoreBreakdown: Mem0Contracts.API.V3.Memories.Search.Reply.Create.Results.ScoreBreakdown?
        public var agentId: String?
        public var appId: String?
        public var runId: String?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var metadata: JSON?
        public var categories: [String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memory: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            score: Double? = nil,
            scoreBreakdown: Mem0Contracts.API.V3.Memories.Search.Reply.Create.Results.ScoreBreakdown? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            runId: String? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.userId = userId
            self.score = score
            self.scoreBreakdown = scoreBreakdown
            self.agentId = agentId
            self.appId = appId
            self.runId = runId
            self.expirationDate = expirationDate
            self.metadata = metadata
            self.categories = categories
            self.updatedAt = updatedAt
        }
    }
}
