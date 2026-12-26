public import Coder
public import IETF_RFC_9562
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct EventStep: Sendable {
        package let contract: Mem0Contracts.API
        package let eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Mem0.Path.V1 {
    public func event(_ eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Mem0.Path.V1.EventStep { .init(contract: contract, eventId: eventId) }
}

extension Mem0.Path.V1.EventStep {
    public func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Event.Reply.Get { try await self.contract.v1.event.get(eventId: self.eventId) }
}
