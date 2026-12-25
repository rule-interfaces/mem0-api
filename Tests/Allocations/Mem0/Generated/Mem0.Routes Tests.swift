#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mem0
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Mem0Contracts.API.V1.Agents.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Agents.Create.route) }
            Self.record("Mem0Contracts.API.V1.Apps.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Apps.Create.route) }
            Self.record("Mem0Contracts.API.V1.Entities.Filters.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Entities.Filters.Get.route) }
            Self.record("Mem0Contracts.API.V1.Entities.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Entities.Get.route) }
            Self.record("Mem0Contracts.API.V1.Entities.Delete.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Entities.Delete.route) }
            Self.record("Mem0Contracts.API.V1.Events.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Events.Get.route) }
            Self.record("Mem0Contracts.API.V1.Event.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Event.Get.route) }
            Self.record("Mem0Contracts.API.V1.Exports.Get.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Exports.Get.Create.route) }
            Self.record("Mem0Contracts.API.V1.Exports.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Exports.Create.route) }
            Self.record("Mem0Contracts.API.V1.Memories.Events.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.Events.Get.route) }
            Self.record("Mem0Contracts.API.V1.Memories.Search.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.Search.Create.route) }
            Self.record("Mem0Contracts.API.V1.Memories.History.List.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.V1.Memories.History.List.route) }
            Self.record("Mem0Contracts.API.V1.Memories.GetQuery.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.GetQuery.route) }
            Self.record("Mem0Contracts.API.V1.Memories.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.Create.route) }
            Self.record("Mem0Contracts.API.V1.Memories.DeleteQuery.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.DeleteQuery.route) }
            Self.record("Mem0Contracts.API.V1.Memories.GetEntityType.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.GetEntityType.route) }
            Self.record("Mem0Contracts.API.V1.Memories.GetMemoryId.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.GetMemoryId.route) }
            Self.record("Mem0Contracts.API.V1.Memories.Replace.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.Replace.route) }
            Self.record("Mem0Contracts.API.V1.Memories.DeleteMemoryId.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Memories.DeleteMemoryId.route) }
            Self.record("Mem0Contracts.API.V1.Runs.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Runs.Create.route) }
            Self.record("Mem0Contracts.API.V1.Stats.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Stats.Get.route) }
            Self.record("Mem0Contracts.API.V1.Ping.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Ping.Get.route) }
            Self.record("Mem0Contracts.API.V1.Summary.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Summary.Create.route) }
            Self.record("Mem0Contracts.API.V1.Users.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Users.Create.route) }
            Self.record("Mem0Contracts.API.V1.Feedback.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Feedback.Create.route) }
            Self.record("Mem0Contracts.API.V1.Batch.Replace.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Batch.Replace.route) }
            Self.record("Mem0Contracts.API.V1.Batch.Delete.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V1.Batch.Delete.route) }
            Self.record("Mem0Contracts.API.V2.Entities.Profile.Get.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.V2.Entities.Profile.Get.route) }
            Self.record("Mem0Contracts.API.V2.Entities.List.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Entities.List.route) }
            Self.record("Mem0Contracts.API.V2.Entities.Delete.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Entities.Delete.route) }
            Self.record("Mem0Contracts.API.V2.Memories.Search.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Memories.Search.Create.route) }
            Self.record("Mem0Contracts.API.V2.Memories.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Memories.Create.route) }
            Self.record("Mem0Contracts.API.V2.Profiles.Settings.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Profiles.Settings.Get.route) }
            Self.record("Mem0Contracts.API.V2.Profiles.Settings.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Profiles.Settings.Create.route) }
            Self.record("Mem0Contracts.API.V2.Profiles.Jobs.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Profiles.Jobs.Create.route) }
            Self.record("Mem0Contracts.API.V2.Profiles.Jobs.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V2.Profiles.Jobs.Get.route) }
            Self.record("Mem0Contracts.API.V3.Memories.Add.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V3.Memories.Add.Create.route) }
            Self.record("Mem0Contracts.API.V3.Memories.Search.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V3.Memories.Search.Create.route) }
            Self.record("Mem0Contracts.API.V3.Memories.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.V3.Memories.Create.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Get.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Get.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Create.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Create.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Replace.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Replace.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Delete.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Members.Delete.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Get.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Create.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Create.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Replace.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Replace.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Delete.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Members.Delete.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Get.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Update.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Config.Update.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Get.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Stats.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Get.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Activity.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Get.route", expected: 5) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Memories.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Get.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Runs.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Get.route", expected: 5) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Memory.Sources.Get.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview.Create.route", expected: 4) {
                Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Dream.Preview.Create.route)
            }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.List.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.List.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Create.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Create.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Get.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Get.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Update.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Update.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Delete.route", expected: 3) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Projects.Delete.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.List.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.List.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Create.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Get.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Get.route) }
            Self.record("Mem0Contracts.API.Api.V1.Orgs.Organizations.Delete.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Orgs.Organizations.Delete.route) }
            Self.record("Mem0Contracts.API.Api.V1.Webhooks.Projects.List.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Webhooks.Projects.List.route) }
            Self.record("Mem0Contracts.API.Api.V1.Webhooks.Projects.Create.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Webhooks.Projects.Create.route) }
            Self.record("Mem0Contracts.API.Api.V1.Webhooks.Replace.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Webhooks.Replace.route) }
            Self.record("Mem0Contracts.API.Api.V1.Webhooks.Delete.route", expected: 2) { Benchmark.consume(Mem0Contracts.API.Api.V1.Webhooks.Delete.route) }
        }
    }
#endif
