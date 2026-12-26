public import JSON
public import Mem0_Types

extension Mem0.Path.V1 {
    public struct Users: Sendable {
        package let contract: Mem0Contracts.API
    }
}

extension Mem0.Path.V1 {
    public var users: Mem0.Path.V1.Users { .init(contract: contract) }
}

extension Mem0.Path.V1.Users {
    public func create(userId: String, metadata: JSON? = nil) async throws(Mem0.Failure) -> Mem0.UserResponse {
        try await self.contract.v1.users.create(Mem0Contracts.API.V1.Users.Request.Create(userId: userId, metadata: metadata))
    }
}
