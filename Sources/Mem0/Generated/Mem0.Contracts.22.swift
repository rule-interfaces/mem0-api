public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            var profile: Mem0.API.V2.Entities.Profile { get }
            func list(entityType: String, entityId: String) async throws(Mem0.Failure) -> [Mem0.API.V2.Entities.Reply.List]
            func delete(entityType: String, entityId: String) async throws(Mem0.Failure) -> Mem0.API.V2.Entities.Reply.Delete
        }
    }
}

extension Mem0.API.V2.Entities: HTTP.Interface {}

extension Mem0.API.V2.Entities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/entities"
        \.entityType
        \.entityId
        HTTP.Segment("")
    }
}

extension Mem0.API.V2.Entities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/entities"
        \.entityType
        \.entityId
        HTTP.Segment("")
    }
}

extension Mem0.API.V2.Entities {
    public enum Reply {}
}

extension Mem0.API.V2.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var owner: String?
        public var metadata: JSON?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, createdAt: String? = nil, updatedAt: String? = nil, owner: String? = nil, metadata: JSON? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.owner = owner
            self.metadata = metadata
            self.type = type
        }
    }
}

extension Mem0.API.V2.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var eventId: String?

        public init(message: String? = nil, eventId: String? = nil) {
            self.message = message
            self.eventId = eventId
        }
    }
}
