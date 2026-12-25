public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(orgId: String, projectId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Reply.Get
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        "dream/stats"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var active: Int64?
        public var merged: Int64?
        public var superseded: Int64?
        public var synthesized: Int64?
        public var lastRunAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var processedThrough: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var running: Bool?
        public var nextRunAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            active: Int64? = nil,
            merged: Int64? = nil,
            superseded: Int64? = nil,
            synthesized: Int64? = nil,
            lastRunAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processedThrough: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            running: Bool? = nil,
            nextRunAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.active = active
            self.merged = merged
            self.superseded = superseded
            self.synthesized = synthesized
            self.lastRunAt = lastRunAt
            self.processedThrough = processedThrough
            self.running = running
            self.nextRunAt = nextRunAt
        }
    }
}
