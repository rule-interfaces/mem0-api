public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dream: Dream.Interface, Sendable {
        public protocol Interface {
            var config: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config { get }
            var stats: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats { get }
            var activity: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity { get }
            var runs: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs { get }
            var memory: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory { get }
            var preview: Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview { get }
        }
    }
}

extension Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream: HTTP.Interface {}
