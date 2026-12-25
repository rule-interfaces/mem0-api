extension Mem0 {
    public struct Path: Sendable {
        let contract: Mem0.API
        public var v1: Mem0.Path.V1 { .init(contract: contract) }
        public var v2: Mem0.Path.V2 { .init(contract: contract) }
        public var v3: Mem0.Path.V3 { .init(contract: contract) }
        public var api: Mem0.Path.Api { .init(contract: contract) }

        public init(_ api: Mem0.API) { contract = api }
    }
}
