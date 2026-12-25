public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var organizations: Mem0Contracts.API.Api.V1.Orgs.Organizations { get }
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs: HTTP.Interface {}
