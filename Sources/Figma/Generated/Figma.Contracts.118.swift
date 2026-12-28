public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V2 {
    public struct Webhooks: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V2 {
    public var webhooks: Figma.Path.V2.Webhooks { .init(contract: contract) }
}

extension Figma.Path.V2.Webhooks {
    public func list(context: String? = nil, contextId: String? = nil, planApiId: String? = nil, cursor: String? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V2.Webhooks.Reply.List {
        try await self.contract.v2.webhooks.list(FigmaContracts.API.V2.Webhooks.Request.ListQuery(context: context, contextId: contextId, planApiId: planApiId, cursor: cursor))
    }

    public func create(
        eventType: FigmaContracts.API.V2.Webhooks.Request.Create.EventType,
        context: String,
        contextId: String,
        endpoint: String,
        passcode: String,
        teamId: String? = nil,
        status: FigmaContracts.API.V2.Webhooks.Request.Create.Status? = nil,
        description: String? = nil
    ) async throws(Figma.Failure) -> Figma.Webhook {
        try await self.contract.v2.webhooks.create(
            FigmaContracts.API.V2.Webhooks.Request.Create(
                eventType: eventType,
                context: context,
                contextId: contextId,
                endpoint: endpoint,
                passcode: passcode,
                teamId: teamId,
                status: status,
                description: description
            )
        )
    }
}
