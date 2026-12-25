public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mem0_Types

extension Mem0Contracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0Contracts.API.V1.Feedback.Request.Create) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Feedback.Reply.Create
        }
    }
}

extension Mem0Contracts.API.V1.Feedback: HTTP.Interface {}

extension Mem0Contracts.API.V1.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/feedback"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Feedback.Request.Create.self)
    }
}

extension Mem0Contracts.API.V1.Feedback {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memoryId: String
        public var feedback: Mem0Contracts.API.V1.Feedback.Request.Create.Feedback?
        public var feedbackReason: String?

        public init(memoryId: String, feedback: Mem0Contracts.API.V1.Feedback.Request.Create.Feedback? = nil, feedbackReason: String? = nil) {
            self.memoryId = memoryId
            self.feedback = feedback
            self.feedbackReason = feedbackReason
        }
    }
}

extension Mem0Contracts.API.V1.Feedback {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Feedback.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feedback: Mem0Contracts.API.V1.Feedback.Reply.Create.Feedback?
        public var feedbackReason: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, feedback: Mem0Contracts.API.V1.Feedback.Reply.Create.Feedback? = nil, feedbackReason: String? = nil) {
            self.id = id
            self.feedback = feedback
            self.feedbackReason = feedbackReason
        }
    }
}

extension Mem0Contracts.API.V1.Feedback.Request.Create.Feedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            case "VERY_NEGATIVE": .veryNegative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .veryNegative: "VERY_NEGATIVE"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V1.Feedback.Request.Create {
    public enum Feedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case negative
        case veryNegative
        case other(String)
    }
}

extension Mem0Contracts.API.V1.Feedback.Reply.Create.Feedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            case "VERY_NEGATIVE": .veryNegative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .veryNegative: "VERY_NEGATIVE"
        case .other(let value): value
        }
    }
}

extension Mem0Contracts.API.V1.Feedback.Reply.Create {
    public enum Feedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case negative
        case veryNegative
        case other(String)
    }
}
