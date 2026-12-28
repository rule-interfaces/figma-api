public import Figma_Types

extension Figma.Path.V1.Team {
    public struct ComponentSets: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V1.Team {
    public var componentSets: Figma.Path.V1.Team.ComponentSets { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V1.Team.ComponentSets {
    public func list(pageSize: Double? = nil, after: Double? = nil, before: Double? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.ComponentSets.Reply.List {
        try await self.contract.v1.teams.componentSets.list(teamId: self.teamId, FigmaContracts.API.V1.Teams.ComponentSets.Request.ListQuery(pageSize: pageSize, after: after, before: before))
    }
}
