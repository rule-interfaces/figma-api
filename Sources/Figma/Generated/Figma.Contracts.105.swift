public import Figma_Types

extension Figma.Path.V1.Team {
    public struct Projects: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V1.Team {
    public var projects: Figma.Path.V1.Team.Projects { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V1.Team.Projects {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Projects.Reply.List { try await self.contract.v1.teams.projects.list(teamId: self.teamId) }
}
