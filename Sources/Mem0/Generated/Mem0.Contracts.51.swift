public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: Mem0.API.V1 { get }
            var v2: Mem0.API.V2 { get }
            var v3: Mem0.API.V3 { get }
            var api: Mem0.API.Api { get }
        }
    }
}

extension Mem0.API: HTTP.Interface {}
