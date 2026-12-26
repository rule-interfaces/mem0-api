public import Mem0_Types

extension Mem0.Path.V2 {
    public struct Entities: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2 {
    public var entities: Mem0.Path.V2.Entities { .init(contract: contract) }
}
