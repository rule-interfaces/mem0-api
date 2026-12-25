public import IETF_RFC_9110

extension Mem0 {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, reason: String?)
        case unreachable
        case unreadable
    }
}
