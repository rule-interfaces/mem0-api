public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Apps: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var apps: Mem0.Path.V1.Apps { .init(contract: contract) }
}

extension Mem0.Path.V1.Apps {
    public func create(appId: String, name: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.AppResponse {
        try await self.contract.v1.apps.create(Mem0Contracts.API.V1.Apps.Request.Create(appId: appId, name: name, metadata: metadata))
    }
}
