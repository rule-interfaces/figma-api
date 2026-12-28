public import Figma_Types

extension Figma.Path.V1.Team {
    public struct Components: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V1.Team {
    public var components: Figma.Path.V1.Team.Components { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V1.Team.Components {
    public func list(pageSize: Double? = nil, after: Double? = nil, before: Double? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Components.Reply.List {
        try await self.contract.v1.teams.components.list(teamId: self.teamId, FigmaContracts.API.V1.Teams.Components.Request.ListQuery(pageSize: pageSize, after: after, before: before))
    }
}
