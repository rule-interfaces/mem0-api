public import Mem0_Types

extension Mem0.Path.V2.Profiles {
    public struct Settings: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V2.Profiles {
    public var settings: Mem0.Path.V2.Profiles.Settings { .init(contract: contract) }
}

extension Mem0.Path.V2.Profiles.Settings {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Settings.Reply.Get { try await self.contract.v2.profiles.settings.get() }

    public func create(
        enabled: Bool? = nil,
        entities: Mem0Contracts.API.V2.Profiles.Settings.Request.Create.Entities? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V2.Profiles.Settings.Reply.Create {
        try await self.contract.v2.profiles.settings.create(Mem0Contracts.API.V2.Profiles.Settings.Request.Create(enabled: enabled, entities: entities))
    }
}
