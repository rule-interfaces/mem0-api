public import Mem0_Types

extension Mem0.Path.V2 {
    public struct Profiles: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2 {
    public var profiles: Mem0.Path.V2.Profiles { .init(contract: contract) }
}
