public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V2.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String) async throws(Figma.Failure) -> FigmaContracts.API.V2.Teams.Webhooks.Reply.List
        }
    }
}

extension FigmaContracts.API.V2.Teams.Webhooks: HTTP.Interface {}

extension FigmaContracts.API.V2.Teams.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        \.teamId
        "webhooks"
    }
}

extension FigmaContracts.API.V2.Teams.Webhooks {
    public enum Reply {}
}

extension FigmaContracts.API.V2.Teams.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Figma.Webhook]

        public init(webhooks: [Figma.Webhook]) {
            self.webhooks = webhooks
        }
    }
}
