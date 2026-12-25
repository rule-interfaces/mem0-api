public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Stats.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V1.Stats: HTTP.Interface {}

extension Mem0Contracts.API.V1.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/stats"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V1.Stats {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var totalMemories: Int64?
        public var totalRetrievalEvents: Int64?
        public var totalAddEvents: Int64?
        public var totalApiRetrievalEvents: Int64?
        public var totalRetrievalEventsLimit: Int64?
        public var totalUsersWithMemories: Int64?
        public var totalAgentsWithMemories: Int64?
        public var totalRunsWithMemories: Int64?
        public var memoriesPerUser: Int64?
        public var memoriesPerAgent: Int64?
        public var memoriesPerRun: Int64?

        public init(
            totalMemories: Int64? = nil,
            totalRetrievalEvents: Int64? = nil,
            totalAddEvents: Int64? = nil,
            totalApiRetrievalEvents: Int64? = nil,
            totalRetrievalEventsLimit: Int64? = nil,
            totalUsersWithMemories: Int64? = nil,
            totalAgentsWithMemories: Int64? = nil,
            totalRunsWithMemories: Int64? = nil,
            memoriesPerUser: Int64? = nil,
            memoriesPerAgent: Int64? = nil,
            memoriesPerRun: Int64? = nil
        ) {
            self.totalMemories = totalMemories
            self.totalRetrievalEvents = totalRetrievalEvents
            self.totalAddEvents = totalAddEvents
            self.totalApiRetrievalEvents = totalApiRetrievalEvents
            self.totalRetrievalEventsLimit = totalRetrievalEventsLimit
            self.totalUsersWithMemories = totalUsersWithMemories
            self.totalAgentsWithMemories = totalAgentsWithMemories
            self.totalRunsWithMemories = totalRunsWithMemories
            self.memoriesPerUser = memoriesPerUser
            self.memoriesPerAgent = memoriesPerAgent
            self.memoriesPerRun = memoriesPerRun
        }
    }
}
