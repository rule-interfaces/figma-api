public import Figma_Types

extension Figma.Path.V1.Analytics.Library.Variable {
    public struct Usages: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library.Variable {
    public var usages: Figma.Path.V1.Analytics.Library.Variable.Usages { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.Analytics.Library.Variable.Usages {
    public func list(
        groupBy: FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages.Request.ListQuery.GroupBy,
        cursor: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages.Reply.List {
        try await self.contract.v1.analytics.libraries.variable.usages.list(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages.Request.ListQuery(groupBy: groupBy, cursor: cursor)
        )
    }
}
