public import Figma_Types

extension Figma.Path.V2.Webhook {
    public struct Requests: Sendable {
        package let contract: FigmaContracts.API
        package let webhookId: String
    }
}

extension Figma.Path.V2.Webhook {
    public var requests: Figma.Path.V2.Webhook.Requests { .init(contract: contract, webhookId: webhookId) }
}

extension Figma.Path.V2.Webhook.Requests {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V2.Webhooks.Requests.Reply.List { try await self.contract.v2.webhooks.requests.list(webhookId: self.webhookId) }
}
