public import Mem0_Types

extension Mem0.Path {
    public struct V2: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2 {
    public var entities: Mem0.Path.V2.Entities { .init(contract: contract) }

    public var memories: Mem0.Path.V2.Memories { .init(contract: contract) }

    public var profiles: Mem0.Path.V2.Profiles { .init(contract: contract) }

    public func entity(_ entityType: String, _ entityId: String) -> Mem0.Path.V2.Entity { .init(contract: contract, entityType: entityType, entityId: entityId) }
}
