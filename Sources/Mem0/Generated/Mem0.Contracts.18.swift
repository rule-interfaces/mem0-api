public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mem0.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mem0.API.V1.Feedback.Request.Create) async throws(Mem0.Failure) -> Mem0.API.V1.Feedback.Reply.Create
        }
    }
}

extension Mem0.API.V1.Feedback: HTTP.Interface {}

extension Mem0.API.V1.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/feedback"
        HTTP.Segment("")
        HTTP.Body.json(Mem0.API.V1.Feedback.Request.Create.self)
    }
}

extension Mem0.API.V1.Feedback {
    public enum Request {}
}

extension Mem0.API.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memoryId: String
        public var feedback: Mem0.API.V1.Feedback.Request.Create.Feedback?
        public var feedbackReason: String?

        public init(memoryId: String, feedback: Mem0.API.V1.Feedback.Request.Create.Feedback? = nil, feedbackReason: String? = nil) {
            self.memoryId = memoryId
            self.feedback = feedback
            self.feedbackReason = feedbackReason
        }
    }
}

extension Mem0.API.V1.Feedback {
    public enum Reply {}
}

extension Mem0.API.V1.Feedback.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var feedback: Mem0.API.V1.Feedback.Reply.Create.Feedback?
        public var feedbackReason: String?

        public init(id: String? = nil, feedback: Mem0.API.V1.Feedback.Reply.Create.Feedback? = nil, feedbackReason: String? = nil) {
            self.id = id
            self.feedback = feedback
            self.feedbackReason = feedbackReason
        }
    }
}

extension Mem0.API.V1.Feedback.Request.Create {
    public enum Feedback: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pOSITIVE
        case nEGATIVE
        case vERYNEGATIVE
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "POSITIVE": .pOSITIVE
                case "NEGATIVE": .nEGATIVE
                case "VERY_NEGATIVE": .vERYNEGATIVE
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pOSITIVE: "POSITIVE"
            case .nEGATIVE: "NEGATIVE"
            case .vERYNEGATIVE: "VERY_NEGATIVE"
            case .other(let value): value
            }
        }
    }
}

extension Mem0.API.V1.Feedback.Reply.Create {
    public enum Feedback: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pOSITIVE
        case nEGATIVE
        case vERYNEGATIVE
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "POSITIVE": .pOSITIVE
                case "NEGATIVE": .nEGATIVE
                case "VERY_NEGATIVE": .vERYNEGATIVE
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pOSITIVE: "POSITIVE"
            case .nEGATIVE: "NEGATIVE"
            case .vERYNEGATIVE: "VERY_NEGATIVE"
            case .other(let value): value
            }
        }
    }
}
