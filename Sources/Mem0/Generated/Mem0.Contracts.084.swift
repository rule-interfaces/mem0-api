public import Mem0_Types

extension Mem0.Path.V2.Profiles {
    public struct Job: Sendable {
        let contract: Mem0Contracts.API
        let jobId: String
    }
}

extension Mem0.Path.V2.Profiles.Job {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Get { try await self.contract.v2.profiles.jobs.get(jobId: self.jobId) }
}
