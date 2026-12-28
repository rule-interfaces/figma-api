public import Figma_Types

extension Figma.Path.V1.AiUsage {
    public struct Daily: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1.AiUsage {
    public var daily: Figma.Path.V1.AiUsage.Daily { .init(contract: contract) }
}

extension Figma.Path.V1.AiUsage.Daily {
    public func list(
        startDate: String,
        endDate: String,
        userEmail: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.AiUsage.Daily.Reply.List {
        try await self.contract.v1.aiUsage.daily.list(FigmaContracts.API.V1.AiUsage.Daily.Request.ListQuery(startDate: startDate, endDate: endDate, userEmail: userEmail, limit: limit, cursor: cursor))
    }
}
