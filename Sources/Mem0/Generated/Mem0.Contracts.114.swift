public import Mem0_Types

extension Mem0.Path.Api.V1 {
    public struct Webhook: Sendable {
        package let contract: Mem0Contracts.API
        package let webhookId: String
    }
}

extension Mem0.Path.Api.V1 {
    public func webhook(_ webhookId: String) -> Mem0.Path.Api.V1.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension Mem0.Path.Api.V1.Webhook {
    public func replace(
        name: String? = nil,
        url: String? = nil,
        eventTypes: [Mem0Contracts.API.Api.V1.Webhooks.Request.Replace.EventTypes]? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Reply.Replace {
        try await self.contract.api.v1.webhooks.replace(webhookId: self.webhookId, Mem0Contracts.API.Api.V1.Webhooks.Request.Replace(name: name, url: url, eventTypes: eventTypes))
    }

    public func delete() async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Webhooks.Reply.Delete { try await self.contract.api.v1.webhooks.delete(webhookId: self.webhookId) }
}
