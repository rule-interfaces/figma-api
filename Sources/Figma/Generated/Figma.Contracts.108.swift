public import Figma_Types

extension Figma.Path.V1.Team {
    public struct Styles: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V1.Team {
    public var styles: Figma.Path.V1.Team.Styles { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V1.Team.Styles {
    public func list(pageSize: Double? = nil, after: Double? = nil, before: Double? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Styles.Reply.List {
        try await self.contract.v1.teams.styles.list(teamId: self.teamId, FigmaContracts.API.V1.Teams.Styles.Request.ListQuery(pageSize: pageSize, after: after, before: before))
    }
}
