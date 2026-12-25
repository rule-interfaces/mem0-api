public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mem0.API.Api.V1.Orgs.Organizations.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dream: Dream.Interface, Sendable {
        public protocol Interface {
            var config: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Config { get }
            var stats: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats { get }
            var activity: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity { get }
            var runs: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs { get }
            var memory: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory { get }
            var preview: Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview { get }
        }
    }
}

extension Mem0.API.Api.V1.Orgs.Organizations.Projects.Dream: HTTP.Interface {}
