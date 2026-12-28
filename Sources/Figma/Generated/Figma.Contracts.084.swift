public import Figma_Types

extension Figma.Path.V1.Analytics.Library.Variable {
    public struct Actions: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library.Variable {
    public var actions: Figma.Path.V1.Analytics.Library.Variable.Actions { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.Analytics.Library.Variable.Actions {
    public func list(
        groupBy: FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions.Request.ListQuery.GroupBy,
        cursor: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions.Reply.List {
        try await self.contract.v1.analytics.libraries.variable.actions.list(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions.Request.ListQuery(groupBy: groupBy, cursor: cursor, startDate: startDate, endDate: endDate)
        )
    }
}
