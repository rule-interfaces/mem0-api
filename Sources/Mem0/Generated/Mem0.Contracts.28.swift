public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var entities: Mem0.API.V2.Entities { get }
            var memories: Mem0.API.V2.Memories { get }
            var profiles: Mem0.API.V2.Profiles { get }
        }
    }
}

extension Mem0.API.V2: HTTP.Interface {}
