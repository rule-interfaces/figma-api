public import Figma_Types

extension Figma.Path.V1.Analytics.Library.Component {
    public struct Actions: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library.Component {
    public var actions: Figma.Path.V1.Analytics.Library.Component.Actions { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.Analytics.Library.Component.Actions {
    public func list(
        groupBy: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery.GroupBy,
        cursor: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List {
        try await self.contract.v1.analytics.libraries.component.actions.list(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery(groupBy: groupBy, cursor: cursor, startDate: startDate, endDate: endDate)
        )
    }
}
