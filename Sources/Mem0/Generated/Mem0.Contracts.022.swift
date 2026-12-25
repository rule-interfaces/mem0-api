public import Coder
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

extension Mem0Contracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            var profile: Mem0Contracts.API.V2.Entities.Profile { get }
            func list(entityType: String, entityId: String) async throws(Mem0.Failure) -> [Mem0Contracts.API.V2.Entities.Reply.List]
            func delete(entityType: String, entityId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Entities.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.V2.Entities: HTTP.Interface {}

extension Mem0Contracts.API.V2.Entities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/entities"
        \.entityType
        \.entityId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V2.Entities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/entities"
        \.entityType
        \.entityId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V2.Entities {
    public enum Reply {}
}

extension Mem0Contracts.API.V2.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var owner: String?
        public var metadata: JSON?
        public var type: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            owner: String? = nil,
            metadata: JSON? = nil,
            type: String? = nil
        ) {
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

extension Mem0Contracts.API.V2.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(message: String? = nil, eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.message = message
            self.eventId = eventId
        }
    }
}
