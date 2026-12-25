public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var settings: Mem0.API.V2.Profiles.Settings { get }
            var jobs: Mem0.API.V2.Profiles.Jobs { get }
        }
    }
}

extension Mem0.API.V2.Profiles: HTTP.Interface {}
