public import JSON
public import JSON_Macros

extension Mem0.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: JSON?
        public var message: String?
        public var detail: JSON?

        public init(error: JSON? = nil, message: String? = nil, detail: JSON? = nil) {
            self.error = error
            self.message = message
            self.detail = detail
        }
    }
}

extension Mem0.Failure.Explanation {
    public var reason: String? {
        if let message { return message }
        return Self.text(detail) ?? Self.text(error)
    }

    private static func text(_ json: JSON?) -> String? {
        guard let json else { return nil }
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }
}
