public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V2.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func list(webhookId: String) async throws(Figma.Failure) -> FigmaContracts.API.V2.Webhooks.Requests.Reply.List
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Requests: HTTP.Interface {}

extension FigmaContracts.API.V2.Webhooks.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks"
        \.webhookId
        "requests"
    }
}

extension FigmaContracts.API.V2.Webhooks.Requests {
    public enum Reply {}
}

extension FigmaContracts.API.V2.Webhooks.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var requests: [Figma.WebhookRequest]

        public init(requests: [Figma.WebhookRequest]) {
            self.requests = requests
        }
    }
}
