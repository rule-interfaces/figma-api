#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Figma
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("FigmaContracts.API.V1.Files.Nodes.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Nodes.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Images.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Images.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Meta.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Meta.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Versions.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Versions.List.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.Reactions.List.route", expected: 4) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.Reactions.List.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.Reactions.Create.route", expected: 4) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.Reactions.Create.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.Reactions.Delete.route", expected: 4) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.Reactions.Delete.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.List.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.Create.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.Create.route) }
            Self.record("FigmaContracts.API.V1.Files.Comments.Delete.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Comments.Delete.route) }
            Self.record("FigmaContracts.API.V1.Files.Components.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Components.List.route) }
            Self.record("FigmaContracts.API.V1.Files.ComponentSets.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.ComponentSets.List.route) }
            Self.record("FigmaContracts.API.V1.Files.Styles.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Styles.List.route) }
            Self.record("FigmaContracts.API.V1.Files.Variables.Local.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Variables.Local.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Variables.Published.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Variables.Published.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Variables.Update.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Variables.Update.route) }
            Self.record("FigmaContracts.API.V1.Files.DevResources.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.DevResources.List.route) }
            Self.record("FigmaContracts.API.V1.Files.DevResources.Delete.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.DevResources.Delete.route) }
            Self.record("FigmaContracts.API.V1.Files.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Files.Get.route) }
            Self.record("FigmaContracts.API.V1.Files.Duplicate.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Files.Duplicate.route) }
            Self.record("FigmaContracts.API.V1.Images.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Images.Get.route) }
            Self.record("FigmaContracts.API.V1.Teams.Projects.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.Projects.List.route) }
            Self.record("FigmaContracts.API.V1.Teams.Components.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.Components.List.route) }
            Self.record("FigmaContracts.API.V1.Teams.ComponentSets.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.ComponentSets.List.route) }
            Self.record("FigmaContracts.API.V1.Teams.Styles.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.Styles.List.route) }
            Self.record("FigmaContracts.API.V1.Teams.Create.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Teams.Create.route) }
            Self.record("FigmaContracts.API.V1.Teams.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Teams.Get.route) }
            Self.record("FigmaContracts.API.V1.Teams.Invite.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.Invite.route) }
            Self.record("FigmaContracts.API.V1.Teams.CreateFolder.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Teams.CreateFolder.route) }
            Self.record("FigmaContracts.API.V1.Projects.Meta.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Projects.Meta.Get.route) }
            Self.record("FigmaContracts.API.V1.Projects.Files.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Projects.Files.List.route) }
            Self.record("FigmaContracts.API.V1.Me.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Me.Get.route) }
            Self.record("FigmaContracts.API.V1.Components.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Components.Get.route) }
            Self.record("FigmaContracts.API.V1.ComponentSets.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.ComponentSets.Get.route) }
            Self.record("FigmaContracts.API.V1.Styles.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Styles.Get.route) }
            Self.record("FigmaContracts.API.V1.ActivityLogs.List.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.ActivityLogs.List.route) }
            Self.record("FigmaContracts.API.V1.DeveloperLogs.Create.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.DeveloperLogs.Create.route) }
            Self.record("FigmaContracts.API.V1.AiUsage.Daily.List.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.AiUsage.Daily.List.route) }
            Self.record("FigmaContracts.API.V1.Payments.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Payments.Get.route) }
            Self.record("FigmaContracts.API.V1.DevResources.Create.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.DevResources.Create.route) }
            Self.record("FigmaContracts.API.V1.DevResources.Update.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.DevResources.Update.route) }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.List.route", expected: 3) {
                Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.List.route)
            }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Component.Usages.List.route", expected: 3) {
                Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Component.Usages.List.route)
            }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Style.Actions.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Style.Actions.List.route) }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Style.Usages.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Style.Usages.List.route) }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions.List.route", expected: 3) {
                Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions.List.route)
            }
            Self.record("FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages.List.route", expected: 3) {
                Benchmark.consume(FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages.List.route)
            }
            Self.record("FigmaContracts.API.V1.Oembed.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V1.Oembed.Get.route) }
            Self.record("FigmaContracts.API.V2.Teams.Folders.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Teams.Folders.List.route) }
            Self.record("FigmaContracts.API.V2.Teams.Webhooks.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Teams.Webhooks.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("FigmaContracts.API.V2.Folders.Folders.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Folders.Folders.List.route) }
            Self.record("FigmaContracts.API.V2.Folders.Files.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Folders.Files.List.route) }
            Self.record("FigmaContracts.API.V2.Folders.Meta.Get.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Folders.Meta.Get.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.Requests.List.route", expected: 3) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.Requests.List.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.List.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.List.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.Create.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.Create.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.Get.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.Get.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.Update.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.Update.route) }
            Self.record("FigmaContracts.API.V2.Webhooks.Delete.route", expected: 2) { Benchmark.consume(FigmaContracts.API.V2.Webhooks.Delete.route) }
        }
    }
#endif
