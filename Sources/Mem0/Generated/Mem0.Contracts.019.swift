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
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: Mem0Contracts.API.V1.Batch.Request.Replace) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Batch.Reply.Replace
            func delete(_ request: Mem0Contracts.API.V1.Batch.Request.Delete) async throws(Mem0.Failure) -> Mem0Contracts.API.V1.Batch.Reply.Delete
        }
    }
}

extension Mem0Contracts.API.V1.Batch: HTTP.Interface {}

extension Mem0Contracts.API.V1.Batch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/batch"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Batch.Request.Replace.self)
    }
}

extension Mem0Contracts.API.V1.Batch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/batch"
        HTTP.Segment("")
        HTTP.Body.json(Mem0Contracts.API.V1.Batch.Request.Delete.self)
    }
}

extension Mem0Contracts.API.V1.Batch {
    public enum Request {}
}

extension Mem0Contracts.API.V1.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var memories: [Mem0Contracts.API.V1.Batch.Request.Replace.Memories]

        public init(memories: [Mem0Contracts.API.V1.Batch.Request.Replace.Memories]) {
            self.memories = memories
        }
    }
}

extension Mem0Contracts.API.V1.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var memories: [Mem0Contracts.API.V1.Batch.Request.Delete.Memories]

        public init(memories: [Mem0Contracts.API.V1.Batch.Request.Delete.Memories]) {
            self.memories = memories
        }
    }
}

extension Mem0Contracts.API.V1.Batch {
    public enum Reply {}
}

extension Mem0Contracts.API.V1.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.V1.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Mem0Contracts.API.V1.Batch.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memories: Hashable, Sendable, JSON.Coded {
        public var memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var text: String?
        public var metadata: JSON?

        public init(memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, text: String? = nil, metadata: JSON? = nil) {
            self.memoryId = memoryId
            self.text = text
            self.metadata = metadata
        }
    }
}

extension Mem0Contracts.API.V1.Batch.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memories: Hashable, Sendable, JSON.Coded {
        public var memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(memoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.memoryId = memoryId
        }
    }
}
