public import Coder
public import IETF_RFC_3339
public import JSON
public import Mem0_Types

extension Mem0.Path.V3.Memories {
    public struct Add: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V3.Memories {
    public var add: Mem0.Path.V3.Memories.Add { .init(contract: contract) }
}

extension Mem0.Path.V3.Memories.Add {
    public func create(
        messages: [Mem0Contracts.API.V3.Memories.Add.Request.Create.Messages],
        userId: String? = nil,
        agentId: String? = nil,
        runId: String? = nil,
        metadata: JSON? = nil,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        customInstructions: String? = nil,
        agentCustomInstructions: String? = nil,
        customCategories: [[String: String]]? = nil,
        infer: Bool? = nil,
        appId: String? = nil,
        immutable: Bool? = nil,
        includes: String? = nil,
        excludes: String? = nil,
        enableGraph: Bool? = nil,
        structuredDataSchema: JSON? = nil,
        outputFormat: String? = nil,
        promptProfileId: String? = nil,
        temporalReasoning: Bool? = nil,
        timezone: String? = nil,
        observationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        observationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        timestamp: Int64? = nil
    ) async throws(Mem0.Failure) -> Mem0Contracts.API.V3.Memories.Add.Reply.Create {
        try await self.contract.v3.memories.add.create(
            Mem0Contracts.API.V3.Memories.Add.Request.Create(
                messages: messages,
                userId: userId,
                agentId: agentId,
                runId: runId,
                metadata: metadata,
                expirationDate: expirationDate,
                customInstructions: customInstructions,
                agentCustomInstructions: agentCustomInstructions,
                customCategories: customCategories,
                infer: infer,
                appId: appId,
                immutable: immutable,
                includes: includes,
                excludes: excludes,
                enableGraph: enableGraph,
                structuredDataSchema: structuredDataSchema,
                outputFormat: outputFormat,
                promptProfileId: promptProfileId,
                temporalReasoning: temporalReasoning,
                timezone: timezone,
                observationDatetime: observationDatetime,
                observationDate: observationDate,
                timestamp: timestamp
            )
        )
    }
}
