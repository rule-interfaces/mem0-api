public import Mem0_Types

extension Mem0 {
    public struct Path: Sendable {
        package let contract: Mem0Contracts.API

        public init(_ api: Mem0Contracts.API) { contract = api }
    }
}
