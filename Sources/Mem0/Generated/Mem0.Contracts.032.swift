public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var memories: Mem0Contracts.API.V3.Memories { get }
        }
    }
}

extension Mem0Contracts.API.V3: HTTP.Interface {}
