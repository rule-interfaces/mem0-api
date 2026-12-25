public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.Api.V1.Orgs.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var members: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members { get }
            var dream: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream { get }
            func list(orgId: String) async throws(Mem0.Failure) -> [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.List]
            func create(
                orgId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Create
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Create
            func get(orgId: String, projectId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Get
            func update(
                orgId: String,
                projectId: String,
                _ request: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Update
            ) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Update
            func delete(orgId: String, projectId: String) async throws(Mem0.Failure) -> Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects: HTTP.Interface {}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Create.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request.Update.self)
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/organizations"
        \.orgId
        "projects"
        \.projectId
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects {
    public enum Request {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var customInstructions: [String]?
        public var agentCustomInstructions: String?
        public var customCategories: [JSON]?
        public var multilingual: Bool?
        public var memoryDepth: String?
        public var decay: Bool?
        public var enableGraph: Bool?
        public var version: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            customInstructions: [String]? = nil,
            agentCustomInstructions: String? = nil,
            customCategories: [JSON]? = nil,
            multilingual: Bool? = nil,
            memoryDepth: String? = nil,
            decay: Bool? = nil,
            enableGraph: Bool? = nil,
            version: String? = nil
        ) {
            self.name = name
            self.description = description
            self.customInstructions = customInstructions
            self.agentCustomInstructions = agentCustomInstructions
            self.customCategories = customCategories
            self.multilingual = multilingual
            self.memoryDepth = memoryDepth
            self.decay = decay
            self.enableGraph = enableGraph
            self.version = version
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects {
    public enum Reply {}
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var name: String?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.List.Members]?
        public var usecase: String?
        public var memoryDepth: String?
        public var inclusionPrompt: String?
        public var exclusionPrompt: String?
        public var customCategories: [JSON]?
        public var customInstructions: String?
        public var updateCustomInstructions: String?
        public var summaryCustomInstructions: String?
        public var summaryBatchSize: Int64?
        public var summaryMaxTokens: Int64?
        public var expirationDate: String?
        public var enableGraph: Bool?
        public var multilingual: Bool?
        public var version: String?
        public var isDefault: Bool?
        public var activePromptProfile: String?
        public var decay: Bool?
        public var userRole: String?

        public init(
            projectId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.List.Members]? = nil,
            usecase: String? = nil,
            memoryDepth: String? = nil,
            inclusionPrompt: String? = nil,
            exclusionPrompt: String? = nil,
            customCategories: [JSON]? = nil,
            customInstructions: String? = nil,
            updateCustomInstructions: String? = nil,
            summaryCustomInstructions: String? = nil,
            summaryBatchSize: Int64? = nil,
            summaryMaxTokens: Int64? = nil,
            expirationDate: String? = nil,
            enableGraph: Bool? = nil,
            multilingual: Bool? = nil,
            version: String? = nil,
            isDefault: Bool? = nil,
            activePromptProfile: String? = nil,
            decay: Bool? = nil,
            userRole: String? = nil
        ) {
            self.projectId = projectId
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.members = members
            self.usecase = usecase
            self.memoryDepth = memoryDepth
            self.inclusionPrompt = inclusionPrompt
            self.exclusionPrompt = exclusionPrompt
            self.customCategories = customCategories
            self.customInstructions = customInstructions
            self.updateCustomInstructions = updateCustomInstructions
            self.summaryCustomInstructions = summaryCustomInstructions
            self.summaryBatchSize = summaryBatchSize
            self.summaryMaxTokens = summaryMaxTokens
            self.expirationDate = expirationDate
            self.enableGraph = enableGraph
            self.multilingual = multilingual
            self.version = version
            self.isDefault = isDefault
            self.activePromptProfile = activePromptProfile
            self.decay = decay
            self.userRole = userRole
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(message: String? = nil, projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.message = message
            self.projectId = projectId
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var name: String?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Get.Members]?
        public var usecase: String?
        public var memoryDepth: String?
        public var inclusionPrompt: String?
        public var exclusionPrompt: String?
        public var customCategories: [JSON]?
        public var customInstructions: String?
        public var updateCustomInstructions: String?
        public var summaryCustomInstructions: String?
        public var summaryBatchSize: Int64?
        public var summaryMaxTokens: Int64?
        public var expirationDate: String?
        public var enableGraph: Bool?
        public var multilingual: Bool?
        public var version: String?
        public var isDefault: Bool?
        public var activePromptProfile: String?
        public var decay: Bool?
        public var userRole: String?

        public init(
            projectId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            members: [Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Get.Members]? = nil,
            usecase: String? = nil,
            memoryDepth: String? = nil,
            inclusionPrompt: String? = nil,
            exclusionPrompt: String? = nil,
            customCategories: [JSON]? = nil,
            customInstructions: String? = nil,
            updateCustomInstructions: String? = nil,
            summaryCustomInstructions: String? = nil,
            summaryBatchSize: Int64? = nil,
            summaryMaxTokens: Int64? = nil,
            expirationDate: String? = nil,
            enableGraph: Bool? = nil,
            multilingual: Bool? = nil,
            version: String? = nil,
            isDefault: Bool? = nil,
            activePromptProfile: String? = nil,
            decay: Bool? = nil,
            userRole: String? = nil
        ) {
            self.projectId = projectId
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.members = members
            self.usecase = usecase
            self.memoryDepth = memoryDepth
            self.inclusionPrompt = inclusionPrompt
            self.exclusionPrompt = exclusionPrompt
            self.customCategories = customCategories
            self.customInstructions = customInstructions
            self.updateCustomInstructions = updateCustomInstructions
            self.summaryCustomInstructions = summaryCustomInstructions
            self.summaryBatchSize = summaryBatchSize
            self.summaryMaxTokens = summaryMaxTokens
            self.expirationDate = expirationDate
            self.enableGraph = enableGraph
            self.multilingual = multilingual
            self.version = version
            self.isDefault = isDefault
            self.activePromptProfile = activePromptProfile
            self.decay = decay
            self.userRole = userRole
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var role: String?
        public var email: String?

        public init(username: String? = nil, role: String? = nil, email: String? = nil) {
            self.username = username
            self.role = role
            self.email = email
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var role: String?
        public var email: String?

        public init(username: String? = nil, role: String? = nil, email: String? = nil) {
            self.username = username
            self.role = role
            self.email = email
        }
    }
}
