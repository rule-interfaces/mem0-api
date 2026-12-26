public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Feedback: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var feedback: Mem0.Path.V1.Feedback { .init(contract: contract) }
}

extension Mem0.Path.V1.Feedback {
    public func create(
        memoryId: String,
        feedback: Mem0Contracts.API.V1.Feedback.Request.Create.Feedback? = nil,
        feedbackReason: String? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Feedback.Reply.Create {
        try await self.contract.v1.feedback.create(Mem0Contracts.API.V1.Feedback.Request.Create(memoryId: memoryId, feedback: feedback, feedbackReason: feedbackReason))
    }
}
