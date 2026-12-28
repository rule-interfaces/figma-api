public import Figma_Types

extension Figma.Path.V1 {
    public struct ActivityLogs: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var activityLogs: Figma.Path.V1.ActivityLogs { .init(contract: contract) }
}

extension Figma.Path.V1.ActivityLogs {
    public func list(
        events: String? = nil,
        startTime: Double? = nil,
        endTime: Double? = nil,
        limit: Double? = nil,
        order: FigmaContracts.API.V1.ActivityLogs.Request.ListQuery.Order? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.ActivityLogs.Reply.List {
        try await self.contract.v1.activityLogs.list(FigmaContracts.API.V1.ActivityLogs.Request.ListQuery(events: events, startTime: startTime, endTime: endTime, limit: limit, order: order))
    }
}
