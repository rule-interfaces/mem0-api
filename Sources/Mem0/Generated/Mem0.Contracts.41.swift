public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memory: Memory.Interface, Sendable {
        public protocol Interface {
            var sources: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources { get }
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory: HTTP.Interface {}
