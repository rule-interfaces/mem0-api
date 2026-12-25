public import Coder
public import IETF_RFC_9562
public import Mem0_Types

extension Mem0.Path {
    public struct V1: Sendable {
        let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var agents: Mem0.Path.V1.Agents { .init(contract: contract) }

    public var apps: Mem0.Path.V1.Apps { .init(contract: contract) }

    public var entities: Mem0.Path.V1.Entities { .init(contract: contract) }

    public var events: Mem0.Path.V1.Events { .init(contract: contract) }

    public var event: Mem0.Path.V1.Event { .init(contract: contract) }

    public var exports: Mem0.Path.V1.Exports { .init(contract: contract) }

    public var memories: Mem0.Path.V1.Memories { .init(contract: contract) }

    public var runs: Mem0.Path.V1.Runs { .init(contract: contract) }

    public var stats: Mem0.Path.V1.Stats { .init(contract: contract) }

    public var ping: Mem0.Path.V1.Ping { .init(contract: contract) }

    public var summary: Mem0.Path.V1.Summary { .init(contract: contract) }

    public var users: Mem0.Path.V1.Users { .init(contract: contract) }

    public var feedback: Mem0.Path.V1.Feedback { .init(contract: contract) }

    public var batch: Mem0.Path.V1.Batch { .init(contract: contract) }

    public func event(_ eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Mem0.Path.V1.EventStep { .init(contract: contract, eventId: eventId) }

    public func memory(_ memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Mem0.Path.V1.Memory { .init(contract: contract, memoryId: memoryId) }
}
