public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Event: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var event: Mem0.Path.V1.Event { .init(contract: contract) }
}
