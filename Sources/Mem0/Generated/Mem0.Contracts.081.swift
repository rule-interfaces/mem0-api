public import Mem0_Types

extension Mem0.Path.V2 {
    public struct Profiles: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2.Profiles {
    public var settings: Mem0.Path.V2.Profiles.Settings { .init(contract: contract) }

    public var jobs: Mem0.Path.V2.Profiles.Jobs { .init(contract: contract) }

    public func job(_ jobId: String) -> Mem0.Path.V2.Profiles.Job { .init(contract: contract, jobId: jobId) }
}
