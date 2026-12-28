public import Figma_Types

extension Figma.Path.V2.Team {
    public struct Folders: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V2.Team {
    public var folders: Figma.Path.V2.Team.Folders { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V2.Team.Folders {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V2.Teams.Folders.Reply.List { try await self.contract.v2.teams.folders.list(teamId: self.teamId) }
}
