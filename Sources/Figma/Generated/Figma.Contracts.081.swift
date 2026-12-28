public import Figma_Types

extension Figma.Path.V1.Analytics.Library.Style {
    public struct Actions: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library.Style {
    public var actions: Figma.Path.V1.Analytics.Library.Style.Actions { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.Analytics.Library.Style.Actions {
    public func list(
        groupBy: FigmaContracts.API.V1.Analytics.Libraries.Style.Actions.Request.ListQuery.GroupBy,
        cursor: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Analytics.Libraries.Style.Actions.Reply.List {
        try await self.contract.v1.analytics.libraries.style.actions.list(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Analytics.Libraries.Style.Actions.Request.ListQuery(groupBy: groupBy, cursor: cursor, startDate: startDate, endDate: endDate)
        )
    }
}
