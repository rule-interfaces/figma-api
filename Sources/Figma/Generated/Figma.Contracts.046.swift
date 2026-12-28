public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var files: FigmaContracts.API.V1.Files { get }
            var images: FigmaContracts.API.V1.Images { get }
            var teams: FigmaContracts.API.V1.Teams { get }
            var projects: FigmaContracts.API.V1.Projects { get }
            var me: FigmaContracts.API.V1.Me { get }
            var components: FigmaContracts.API.V1.Components { get }
            var componentSets: FigmaContracts.API.V1.ComponentSets { get }
            var styles: FigmaContracts.API.V1.Styles { get }
            var activityLogs: FigmaContracts.API.V1.ActivityLogs { get }
            var developerLogs: FigmaContracts.API.V1.DeveloperLogs { get }
            var aiUsage: FigmaContracts.API.V1.AiUsage { get }
            var payments: FigmaContracts.API.V1.Payments { get }
            var devResources: FigmaContracts.API.V1.DevResources { get }
            var analytics: FigmaContracts.API.V1.Analytics { get }
            var oembed: FigmaContracts.API.V1.Oembed { get }
        }
    }
}

extension FigmaContracts.API.V1: HTTP.Interface {}
