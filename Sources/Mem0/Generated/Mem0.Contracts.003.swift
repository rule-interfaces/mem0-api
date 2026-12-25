public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Entities.Filters.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V1.Entities.Filters: HTTP.Interface {}

extension Mem0Contracts.API.V1.Entities.Filters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entities/filters"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V1.Entities.Filters {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Entities.Filters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var eventType: [String]?
        public var categories: [JSON]?
        public var users: [String]?
        public var parameters: [Mem0Contracts.API.V1.Entities.Filters.Reply.Get.Parameters]?

        public init(eventType: [String]? = nil, categories: [JSON]? = nil, users: [String]? = nil, parameters: [Mem0Contracts.API.V1.Entities.Filters.Reply.Get.Parameters]? = nil) {
            self.eventType = eventType
            self.categories = categories
            self.users = users
            self.parameters = parameters
        }
    }
}

extension Mem0Contracts.API.V1.Entities.Filters.Reply.Get.Parameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var label: String?

        public init(value: String? = nil, label: String? = nil) {
            self.value = value
            self.label = label
        }
    }
}

extension Mem0Contracts.API.V1.Entities.Filters.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var label: String?
        public var type: String?
        public var placeholder: String?
        public var options: [Mem0Contracts.API.V1.Entities.Filters.Reply.Get.Parameters.Options]?

        public init(name: String? = nil, label: String? = nil, type: String? = nil, placeholder: String? = nil, options: [Mem0Contracts.API.V1.Entities.Filters.Reply.Get.Parameters.Options]? = nil) {
            self.name = name
            self.label = label
            self.type = type
            self.placeholder = placeholder
            self.options = options
        }
    }
}
