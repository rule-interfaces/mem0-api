public import JSON
public import Mem0_Types

extension Mem0.Path.V1.Exports {
    public struct Get: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1.Exports {
    public var get: Mem0.Path.V1.Exports.Get { .init(contract: contract) }
}

extension Mem0.Path.V1.Exports.Get {
    public func create(
        memoryExportId: String? = nil,
        filters: Mem0Contracts.API.V1.Exports.Get.Request.Create.Filters? = nil,
        orgId: String? = nil,
        projectId: String? = nil
    ) async throws(Mem0.Failure) -> JSON {
        try await self.contract.v1.exports.get.create(Mem0Contracts.API.V1.Exports.Get.Request.Create(memoryExportId: memoryExportId, filters: filters, orgId: orgId, projectId: projectId))
    }
}
