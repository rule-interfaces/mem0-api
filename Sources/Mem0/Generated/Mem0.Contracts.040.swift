public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            func get(orgId: String, projectId: String, memoryId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        HTTP.Segment.Value<String>(after: "projects")
        "dream/memory"
        \.memoryId
        "sources"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var memoryId: String?
        public var synthesized: Bool?
        public var sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources]?

        public init(memoryId: String? = nil, synthesized: Bool? = nil, sources: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources]? = nil) {
            self.memoryId = memoryId
            self.synthesized = synthesized
            self.sources = sources
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources.LifecycleState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "merged": .merged
            case "superseded": .superseded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .merged: "merged"
        case .superseded: "superseded"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources {
    public enum LifecycleState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case merged
        case superseded
        case other(String)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var text: String?
        public var lifecycleState: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources.LifecycleState?

        public init(id: String? = nil, text: String? = nil, lifecycleState: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Reply.Get.Sources.LifecycleState? = nil) {
            self.id = id
            self.text = text
            self.lifecycleState = lifecycleState
        }
    }
}
