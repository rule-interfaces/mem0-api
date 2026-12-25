public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var agents: Mem0Contracts.API.V1.Agents { get }
            var apps: Mem0Contracts.API.V1.Apps { get }
            var entities: Mem0Contracts.API.V1.Entities { get }
            var events: Mem0Contracts.API.V1.Events { get }
            var event: Mem0Contracts.API.V1.Event { get }
            var exports: Mem0Contracts.API.V1.Exports { get }
            var memories: Mem0Contracts.API.V1.Memories { get }
            var runs: Mem0Contracts.API.V1.Runs { get }
            var stats: Mem0Contracts.API.V1.Stats { get }
            var ping: Mem0Contracts.API.V1.Ping { get }
            var summary: Mem0Contracts.API.V1.Summary { get }
            var users: Mem0Contracts.API.V1.Users { get }
            var feedback: Mem0Contracts.API.V1.Feedback { get }
            var batch: Mem0Contracts.API.V1.Batch { get }
        }
    }
}

extension Mem0Contracts.API.V1: HTTP.Interface {}
