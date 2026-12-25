public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mem0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var agentId: String?
        public var name: String?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var graphEntities: JSON?
        public var isDeleted: Bool?
        public var project: Int64?

        public init(
            id: Int64? = nil,
            agentId: String? = nil,
            name: String? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            graphEntities: JSON? = nil,
            isDeleted: Bool? = nil,
            project: Int64? = nil
        ) {
            self.id = id
            self.agentId = agentId
            self.name = name
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.graphEntities = graphEntities
            self.isDeleted = isDeleted
            self.project = project
        }
    }
}
