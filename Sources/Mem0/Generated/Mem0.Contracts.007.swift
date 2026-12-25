public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Exports.Get.Request.Create) async throws(Mem0.Failure) -> JSON
        }
    }
}

extension Mem0Contracts.API.V1.Exports.Get: HTTP.Interface {}

extension Mem0Contracts.API.V1.Exports.Get.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/exports/get"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Exports.Get.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Exports.Get {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Exports.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memoryExportId: String?
        public var filters: Mem0Contracts.API.V1.Exports.Get.Request.Create.Filters?
        public var orgId: String?
        public var projectId: String?

        public init(memoryExportId: String? = nil, filters: Mem0Contracts.API.V1.Exports.Get.Request.Create.Filters? = nil, orgId: String? = nil, projectId: String? = nil) {
            self.memoryExportId = memoryExportId
            self.filters = filters
            self.orgId = orgId
            self.projectId = projectId
        }
    }
}

extension Mem0Contracts.API.V1.Exports.Get.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var agentId: String?
        public var appId: String?
        public var runId: String?
        public var createdAt: String?
        public var updatedAt: String?

        public init(userId: String? = nil, agentId: String? = nil, appId: String? = nil, runId: String? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.userId = userId
            self.agentId = agentId
            self.appId = appId
            self.runId = runId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
