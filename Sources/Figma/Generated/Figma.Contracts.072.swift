public import Figma_Types

extension Figma.Path.V1 {
    public struct Payments: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var payments: Figma.Path.V1.Payments { .init(contract: contract) }
}

extension Figma.Path.V1.Payments {
    public func get(
        pluginPaymentToken: String? = nil,
        userId: String? = nil,
        communityFileId: String? = nil,
        pluginId: String? = nil,
        widgetId: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Payments.Reply.Get {
        try await self.contract.v1.payments.get(
            FigmaContracts.API.V1.Payments.Request.GetQuery(pluginPaymentToken: pluginPaymentToken, userId: userId, communityFileId: communityFileId, pluginId: pluginId, widgetId: widgetId)
        )
    }
}
