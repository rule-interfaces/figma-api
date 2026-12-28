public import Figma_Types

extension Figma.Path.V2.Team {
    public struct Webhooks: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V2.Team {
    public var webhooks: Figma.Path.V2.Team.Webhooks { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V2.Team.Webhooks {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V2.Teams.Webhooks.Reply.List { try await self.contract.v2.teams.webhooks.list(teamId: self.teamId) }
}
