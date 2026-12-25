public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var settings: Mem0Contracts.API.V2.Profiles.Settings { get }
            var jobs: Mem0Contracts.API.V2.Profiles.Jobs { get }
        }
    }
}

extension Mem0Contracts.API.V2.Profiles: HTTP.Interface {}
