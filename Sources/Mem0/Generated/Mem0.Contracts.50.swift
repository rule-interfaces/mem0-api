public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: Mem0.API.Api.V1 { get }
        }
    }
}

extension Mem0.API.Api: HTTP.Interface {}
