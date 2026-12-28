public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V2 {
    public struct Webhook: Sendable {
        package let contract: FigmaContracts.API
        package let webhookId: String
    }
}

extension Figma.Path.V2 {
    public func webhook(_ webhookId: String) -> Figma.Path.V2.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension Figma.Path.V2.Webhook {
    public func get() async throws(Figma.Failure) -> Figma.Webhook { try await self.contract.v2.webhooks.get(webhookId: self.webhookId) }

    public func update(
        eventType: FigmaContracts.API.V2.Webhooks.Request.Update.EventType,
        endpoint: String,
        passcode: String,
        status: FigmaContracts.API.V2.Webhooks.Request.Update.Status? = nil,
        description: String? = nil
    ) async throws(Figma.Failure) -> Figma.Webhook {
        try await self.contract.v2.webhooks.update(
            webhookId: self.webhookId,
            FigmaContracts.API.V2.Webhooks.Request.Update(eventType: eventType, endpoint: endpoint, passcode: passcode, status: status, description: description)
        )
    }

    public func delete() async throws(Figma.Failure) -> Figma.Webhook { try await self.contract.v2.webhooks.delete(webhookId: self.webhookId) }
}
