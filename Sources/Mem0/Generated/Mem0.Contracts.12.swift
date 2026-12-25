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

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var events: Mem0.API.V1.Memories.Events { get }
            var search: Mem0.API.V1.Memories.Search { get }
            var history: Mem0.API.V1.Memories.History { get }
            func get(_ query: Mem0.API.V1.Memories.Request.GetQueryQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetQuery
            func create(_ request: Mem0.API.V1.Memories.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.Create
            func delete(_ query: Mem0.API.V1.Memories.Request.DeleteQueryQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.DeleteQuery
            func get(entityType: String, entityId: String, _ query: Mem0.API.V1.Memories.Request.GetEntityTypeQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetEntityType
            func get(memoryId: String) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.GetMemoryId
            func replace(memoryId: String, _ request: Mem0.API.V1.Memories.Request.Replace) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.Replace
            func delete(memoryId: String, _ query: Mem0.API.V1.Memories.Request.DeleteMemoryIdQuery) async throws(Mem0.Failure) -> Mem0.API.V1.Memories.Reply.DeleteMemoryId
        }
    }
}

extension Mem0.API.V1.Memories: HTTP.Interface {}

extension Mem0.API.V1.Memories.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories"
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Memories.Request.GetQueryQuery.self)
    }
}

extension Mem0.API.V1.Memories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/memories"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V1.Memories.Request.Create.self)
    }
}

extension Mem0.API.V1.Memories.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/memories"
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Memories.Request.DeleteQueryQuery.self)
    }
}

extension Mem0.API.V1.Memories.GetEntityType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories"
        \.entityType
        \.entityId
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Memories.Request.GetEntityTypeQuery.self)
    }
}

extension Mem0.API.V1.Memories.GetMemoryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/memories"
        \.memoryId
        HTTP.Segment("")
    }
}

extension Mem0.API.V1.Memories.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/memories"
        \.memoryId
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V1.Memories.Request.Replace.self)
    }
}

extension Mem0.API.V1.Memories.DeleteMemoryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/memories"
        \.memoryId
        HTTP.Segment("")
        HTTP.Query.form(Mem0.API.V1.Memories.Request.DeleteMemoryIdQuery.self)
    }
}

extension Mem0.API.V1.Memories {
    public enum Request {}
}

extension Mem0.API.V1.Memories.Request {
    @Form(keys: .snake)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var runId: String?
        public var metadata: [String: String]?
        public var categories: [String]?
        public var orgId: String?
        public var projectId: String?
        public var fields: [String]?
        public var keywords: String?
        public var page: Int64?
        public var pageSize: Int64?
        public var limit: Int64?
        public var startDate: String?
        public var endDate: String?

        public init(
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            runId: String? = nil,
            metadata: [String: String]? = nil,
            categories: [String]? = nil,
            orgId: String? = nil,
            projectId: String? = nil,
            fields: [String]? = nil,
            keywords: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            limit: Int64? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.runId = runId
            self.metadata = metadata
            self.categories = categories
            self.orgId = orgId
            self.projectId = projectId
            self.fields = fields
            self.keywords = keywords
            self.page = page
            self.pageSize = pageSize
            self.limit = limit
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Mem0.API.V1.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [[String: String]]?
        public var agentId: String?
        public var userId: String?
        public var appId: String?
        public var runId: String?
        public var metadata: JSON?
        public var includes: String?
        public var excludes: String?
        public var infer: Bool?
        public var outputFormat: String?
        public var customCategories: JSON?
        public var customInstructions: String?
        public var agentCustomInstructions: String?
        public var immutable: Bool?
        public var asyncMode: Bool?
        public var timestamp: Int64?
        public var expirationDate: String?
        public var orgId: String?
        public var projectId: String?
        public var version: String?

        public init(
            messages: [[String: String]]? = nil,
            agentId: String? = nil,
            userId: String? = nil,
            appId: String? = nil,
            runId: String? = nil,
            metadata: JSON? = nil,
            includes: String? = nil,
            excludes: String? = nil,
            infer: Bool? = nil,
            outputFormat: String? = nil,
            customCategories: JSON? = nil,
            customInstructions: String? = nil,
            agentCustomInstructions: String? = nil,
            immutable: Bool? = nil,
            asyncMode: Bool? = nil,
            timestamp: Int64? = nil,
            expirationDate: String? = nil,
            orgId: String? = nil,
            projectId: String? = nil,
            version: String? = nil
        ) {
            self.messages = messages
            self.agentId = agentId
            self.userId = userId
            self.appId = appId
            self.runId = runId
            self.metadata = metadata
            self.includes = includes
            self.excludes = excludes
            self.infer = infer
            self.outputFormat = outputFormat
            self.customCategories = customCategories
            self.customInstructions = customInstructions
            self.agentCustomInstructions = agentCustomInstructions
            self.immutable = immutable
            self.asyncMode = asyncMode
            self.timestamp = timestamp
            self.expirationDate = expirationDate
            self.orgId = orgId
            self.projectId = projectId
            self.version = version
        }
    }
}

extension Mem0.API.V1.Memories.Request {
    @Form(keys: .snake)
    public struct DeleteQueryQuery: Hashable, Sendable, Form.Coded {
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var runId: String?
        public var metadata: [String: String]?
        public var orgId: String?
        public var projectId: String?

        public init(userId: String? = nil, agentId: String? = nil, appId: String? = nil, runId: String? = nil, metadata: [String: String]? = nil, orgId: String? = nil, projectId: String? = nil) {
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.runId = runId
            self.metadata = metadata
            self.orgId = orgId
            self.projectId = projectId
        }
    }
}

extension Mem0.API.V1.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEntityTypeQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension Mem0.API.V1.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var metadata: JSON?
        public var expirationDate: String?

        public init(text: String? = nil, metadata: JSON? = nil, expirationDate: String? = nil) {
            self.text = text
            self.metadata = metadata
            self.expirationDate = expirationDate
        }
    }
}

extension Mem0.API.V1.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteMemoryIdQuery: Hashable, Sendable, Form.Coded {
        public var deleteLinked: Bool?

        public init(deleteLinked: Bool? = nil) {
            self.deleteLinked = deleteLinked
        }
    }
}

extension Mem0.API.V1.Memories {
    public enum Reply {}
}

extension Mem0.API.V1.Memories.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case list([Mem0.API.V1.Memories.Reply.GetQuery.List])
        indirect case object(Mem0.API.V1.Memories.Reply.GetQuery.Object)
        case other(JSON)
        public static var coder: Mem0.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Mem0.has(json, ["count", "results"]) { return .object(try Mem0.API.V1.Memories.Reply.GetQuery.Object.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Mem0.API.V1.Memories.Reply.GetQuery.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(Mem0.API.V1.Memories.Reply.GetQuery.List.coder).json(value)
                    case .object(let value): try Mem0.API.V1.Memories.Reply.GetQuery.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case list([Mem0.API.V1.Memories.Reply.Create.List])
        indirect case object(Mem0.API.V1.Memories.Reply.Create.Object)
        case other(JSON)
        public static var coder: Mem0.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Mem0.has(json, ["results", "relations"]) { return .object(try Mem0.API.V1.Memories.Reply.Create.Object.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Mem0.API.V1.Memories.Reply.Create.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(Mem0.API.V1.Memories.Reply.Create.List.coder).json(value)
                    case .object(let value): try Mem0.API.V1.Memories.Reply.Create.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var eventId: String?

        public init(message: String? = nil, eventId: String? = nil) {
            self.message = message
            self.eventId = eventId
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEntityType: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V1.Memories.Reply.GetEntityType.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0.API.V1.Memories.Reply.GetEntityType.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMemoryId: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var memory: String?
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var createdAt: String?
        public var updatedAt: String?
        public var expirationDate: String?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var lifecycleState: String?

        public init(
            id: String? = nil,
            memory: String? = nil,
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            expirationDate: String? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            lifecycleState: String? = nil
        ) {
            self.id = id
            self.memory = memory
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.sessionId = sessionId
            self.metadata = metadata
            self.categories = categories
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expirationDate = expirationDate
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
            self.lifecycleState = lifecycleState
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var memory: String?
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var sessionId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var createdAt: String?
        public var updatedAt: String?
        public var expirationDate: String?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var lifecycleState: String?

        public init(
            id: String? = nil,
            memory: String? = nil,
            userId: String? = nil,
            agentId: String? = nil,
            appId: String? = nil,
            sessionId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            expirationDate: String? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            lifecycleState: String? = nil
        ) {
            self.id = id
            self.memory = memory
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.sessionId = sessionId
            self.metadata = metadata
            self.categories = categories
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expirationDate = expirationDate
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
            self.lifecycleState = lifecycleState
        }
    }
}

extension Mem0.API.V1.Memories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMemoryId: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var cascadeCount: Int64?

        public init(message: String? = nil, cascadeCount: Int64? = nil) {
            self.message = message
            self.cascadeCount = cascadeCount
        }
    }
}

extension Mem0.API.V1.Memories.Reply.GetQuery.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memory: String
        public var createdAt: String
        public var updatedAt: String
        public var userId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var expirationDate: String?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var lifecycleState: String?

        public init(
            id: String,
            memory: String,
            createdAt: String,
            updatedAt: String,
            userId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            expirationDate: String? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            lifecycleState: String? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.metadata = metadata
            self.categories = categories
            self.expirationDate = expirationDate
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
            self.lifecycleState = lifecycleState
        }
    }
}

extension Mem0.API.V1.Memories.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memory: String
        public var createdAt: String
        public var updatedAt: String
        public var userId: String?
        public var metadata: JSON?
        public var categories: [String]?
        public var expirationDate: String?
        public var structuredAttributes: JSON?
        public var replacedBy: String?
        public var synthesized: Bool?
        public var lifecycleState: String?

        public init(
            id: String,
            memory: String,
            createdAt: String,
            updatedAt: String,
            userId: String? = nil,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            expirationDate: String? = nil,
            structuredAttributes: JSON? = nil,
            replacedBy: String? = nil,
            synthesized: Bool? = nil,
            lifecycleState: String? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.metadata = metadata
            self.categories = categories
            self.expirationDate = expirationDate
            self.structuredAttributes = structuredAttributes
            self.replacedBy = replacedBy
            self.synthesized = synthesized
            self.lifecycleState = lifecycleState
        }
    }
}

extension Mem0.API.V1.Memories.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Mem0.API.V1.Memories.Reply.GetQuery.Object.Results]
        public var next: String?
        public var previous: String?

        public init(count: Int64, results: [Mem0.API.V1.Memories.Reply.GetQuery.Object.Results], next: String? = nil, previous: String? = nil) {
            self.count = count
            self.results = results
            self.next = next
            self.previous = previous
        }
    }
}

extension Mem0.API.V1.Memories.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var status: String
        public var eventId: String

        public init(message: String, status: String, eventId: String) {
            self.message = message
            self.status = status
            self.eventId = eventId
        }
    }
}

extension Mem0.API.V1.Memories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var status: String
        public var eventId: String

        public init(message: String, status: String, eventId: String) {
            self.message = message
            self.status = status
            self.eventId = eventId
        }
    }
}

extension Mem0.API.V1.Memories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var results: [Mem0.API.V1.Memories.Reply.Create.Object.Results]
        public var relations: [JSON]

        public init(results: [Mem0.API.V1.Memories.Reply.Create.Object.Results], relations: [JSON]) {
            self.results = results
            self.relations = relations
        }
    }
}

extension Mem0.API.V1.Memories.Reply.GetEntityType.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?

        public init(role: String? = nil, content: String? = nil) {
            self.role = role
            self.content = content
        }
    }
}

extension Mem0.API.V1.Memories.Reply.GetEntityType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var memory: String
        public var createdAt: String
        public var updatedAt: String
        public var metadata: JSON?
        public var categories: [String]?
        public var input: [Mem0.API.V1.Memories.Reply.GetEntityType.Results.Input]?
        public var isUpdated: Bool?

        public init(
            id: String,
            memory: String,
            createdAt: String,
            updatedAt: String,
            metadata: JSON? = nil,
            categories: [String]? = nil,
            input: [Mem0.API.V1.Memories.Reply.GetEntityType.Results.Input]? = nil,
            isUpdated: Bool? = nil
        ) {
            self.id = id
            self.memory = memory
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.categories = categories
            self.input = input
            self.isUpdated = isUpdated
        }
    }
}
