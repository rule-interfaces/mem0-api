public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: Mem0Contracts.API.V1 { get }
            var v2: Mem0Contracts.API.V2 { get }
            var v3: Mem0Contracts.API.V3 { get }
            var api: Mem0Contracts.API.Api { get }
        }
    }
}

extension Mem0Contracts.API: HTTP.Interface {}
