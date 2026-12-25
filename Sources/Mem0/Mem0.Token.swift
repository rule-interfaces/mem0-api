public import IETF_RFC_9110

extension Mem0 {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mem0.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mem0.Token: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Mem0.Token {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Authorization") }

    public var credentials: String { "Token \(rawValue)" }
}
