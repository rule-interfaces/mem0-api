public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var orgs: Mem0Contracts.API.Api.V1.Orgs { get }
            var webhooks: Mem0Contracts.API.Api.V1.Webhooks { get }
        }
    }
}

extension Mem0Contracts.API.Api.V1: HTTP.Interface {}
