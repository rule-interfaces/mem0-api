public import Mem0_Types

extension Mem0.Path.V2.Profiles {
    public struct Jobs: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2.Profiles {
    public var jobs: Mem0.Path.V2.Profiles.Jobs { .init(contract: contract) }
}

extension Mem0.Path.V2.Profiles.Jobs {
    public func create(
        _ headers: Mem0Contracts.API.V2.Profiles.Jobs.Request.CreateHeaders,
        _ request: Mem0Contracts.API.V2.Profiles.Jobs.Request.Create
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Jobs.Reply.Create {
        try await self.contract.v2.profiles.jobs.create(headers, request)
    }
}
