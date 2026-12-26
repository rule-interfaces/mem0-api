public import Mem0_Types

extension Mem0.Path.V2.Profiles {
    public struct Job: Sendable {
        package let contract: Mem0Contracts.API
        package let jobId: String
    }
}

extension Mem0.Path.V2.Profiles {
    public func job(_ jobId: String) -> Mem0.Path.V2.Profiles.Job { .init(contract: contract, jobId: jobId) }
}

extension Mem0.Path.V2.Profiles.Job {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get { try await self.contract.v2.profiles.jobs.get(jobId: self.jobId) }
}
