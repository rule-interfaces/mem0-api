public import Mem0_Types

extension Mem0.Path.Api {
    public struct V1: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.Api.V1 {
    public var orgs: Mem0.Path.Api.V1.Orgs { .init(contract: contract) }

    public var webhooks: Mem0.Path.Api.V1.Webhooks { .init(contract: contract) }

    public func webhook(_ webhookId: String) -> Mem0.Path.Api.V1.Webhook { .init(contract: contract, webhookId: webhookId) }
}
