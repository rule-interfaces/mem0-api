public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: Mem0Contracts.API.Api.V1 { get }
        }
    }
}

extension Mem0Contracts.API.Api: HTTP.Interface {}
