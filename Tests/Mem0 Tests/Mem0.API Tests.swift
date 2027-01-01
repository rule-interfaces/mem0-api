import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Mem0
import Mem0_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

extension Mem0.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Mem0.API.Test.Unit {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func read<Value: JSON.Coded>(_ text: Swift.String, as type: Value.Type) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func written<Value: JSON.Coded>(_ value: Value) throws -> Value {
        try Value.coder.parse(json: try Value.coder.json(value))
    }

    @Test
    func `the example that adds memories is read, written and read again`() throws {
        let request = try Self.read(
            #"{"messages":[{"role":"user","content":"I just moved to San Francisco from New York."},{"role":"assistant","content":"Got it, I'll update your location."}],"user_id":"alice"}"#,
            as: Mem0.API.V3.Memories.Add.Request.Create.self
        )
        let reply = try Self.read(
            #"{"event_id":"2c4d1f44-4f7b-4b2f-9f6e-7b5b4f5a1234","status":"PENDING"}"#,
            as: Mem0.API.V3.Memories.Add.Reply.Create.self
        )

        #expect(request.userId == "alice")
        #expect(request.messages.count == 2)
        let requestAgain = try Self.written(request)
        #expect(requestAgain == request)
        #expect(reply.eventId?.text == "2c4d1f44-4f7b-4b2f-9f6e-7b5b4f5a1234")
        let replyAgain = try Self.written(reply)
        #expect(replyAgain == reply)
    }

    @Test
    func `the example that searches memories is read, written and read again`() throws {
        let request = try Self.read(
            #"{"query":"where does the user live?","filters":{"user_id":"alice"},"top_k":10}"#,
            as: Mem0.API.V3.Memories.Search.Request.Create.self
        )
        let reply = try Self.read(
            #"{"results":[{"id":"mem-uuid","memory":"User moved to San Francisco from New York in January 2026","score":0.82,"metadata":{},"categories":["location"],"created_at":"2026-01-15T10:30:00Z","updated_at":"2026-01-15T10:30:00Z"}]}"#,
            as: Mem0.API.V3.Memories.Search.Reply.Create.self
        )

        #expect(request.topK == 10)
        let requestAgain = try Self.written(request)
        #expect(requestAgain == request)
        #expect(reply.results.first?.score == 0.82)
        let replyAgain = try Self.written(reply)
        #expect(replyAgain == reply)
    }

    @Test
    func `the example that lists memories is read, written and read again`() throws {
        let request = try Self.read(#"{"filters":{"user_id":"alice"}}"#, as: Mem0.API.V3.Memories.Request.Create.self)
        let reply = try Self.read(
            #"{"count":123,"next":"https://api.mem0.ai/v3/memories/?page=2&page_size=100","previous":null,"results":[{"id":"mem-uuid","memory":"User moved to San Francisco from New York in January 2026","metadata":{},"categories":["location"],"created_at":"2026-01-15T10:30:00Z","updated_at":"2026-01-15T10:30:00Z"}]}"#,
            as: Mem0.API.V3.Memories.Reply.Create.self
        )

        let requestAgain = try Self.written(request)
        #expect(requestAgain == request)
        #expect(reply.count == 123)
        let replyAgain = try Self.written(reply)
        #expect(replyAgain == reply)
    }

    @Test
    func `a date to search from is read whole or with a fraction`() throws {
        let whole = try Self.read(#"{"query":"q","filters":{},"reference_date":1767225600}"#, as: Mem0.API.V3.Memories.Search.Request.Create.self)
        let fraction = try Self.read(#"{"query":"q","filters":{},"reference_date":1.5}"#, as: Mem0.API.V3.Memories.Search.Request.Create.self)

        #expect(whole.referenceDate == .integer(1_767_225_600))
        #expect(fraction.referenceDate == .number(1.5))
    }

    @Test(arguments: [
        (
            call: Mem0.API.Call.v1(.ping(.get(.init()))),
            target: "/v1/ping/"
        ),
        (
            call: Mem0.API.Call.v1(.memories(.getMemoryId(.init(memoryId: .init(text: "abc"))))),
            target: "/v1/memories/abc/"
        ),
    ])
    func `a path keeps its last slash, after a word and after a parameter, and is read back`(
        call: Mem0.API.Call,
        target: Swift.String
    ) throws {
        #expect(try Mem0.API.router.request(for: call).target.reference == target)
        #expect(try Mem0.API.Laws.reads(call))
    }

    @Test(
        .hang,
        arguments: [
            #"{"error":"limit must be <= 200"}"#,
            #"{"message":"limit must be <= 200"}"#,
            #"{"detail":"limit must be <= 200"}"#,
        ]
    )
    func `each shape of error gives its words as the reason`(body: Swift.String) async {
        let mem0 = Mem0.API(sending: { _ in
            HTTP.Router.Response(status: .badRequest, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Mem0.Failure.refused(.badRequest, reason: "limit must be <= 200")) {
            try await mem0.v1.ping.get()
        }
    }
}
