public import JSON
public import JSON_Macros

extension Mem0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var agentId: String?
        public var name: String?
        public var metadata: JSON?
        public var createdAt: String?
        public var updatedAt: String?
        public var graphEntities: JSON?
        public var isDeleted: Bool?
        public var project: Int64?

        public init(
            id: Int64? = nil,
            agentId: String? = nil,
            name: String? = nil,
            metadata: JSON? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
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
