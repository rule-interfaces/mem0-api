public import Coder
public import Email
import Email_JSON
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ping: Ping.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Ping.Reply.Get
        }
    }
}

extension Mem0Contracts.API.V1.Ping: HTTP.Interface {}

extension Mem0Contracts.API.V1.Ping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ping"
        HTTP.Segment("")
    }
}

extension Mem0Contracts.API.V1.Ping {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Ping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var orgId: String?
        public var projectId: String?
        public var userEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(status: String? = nil, orgId: String? = nil, projectId: String? = nil, userEmail: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.status = status
            self.orgId = orgId
            self.projectId = projectId
            self.userEmail = userEmail
        }
    }
}
