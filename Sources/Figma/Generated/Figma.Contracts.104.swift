public import Coder
public import Email
public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V1 {
    public struct Team: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V1 {
    public func team(_ teamId: String) -> Figma.Path.V1.Team { .init(contract: contract, teamId: teamId) }
}

extension Figma.Path.V1.Team {
    public func get() async throws(Figma.Failure) -> Figma.Team { try await self.contract.v1.teams.get(teamId: self.teamId) }

    public func invite(
        emails: [Coder::Coder.Text<Email::Email.Address>],
        role: FigmaContracts.API.V1.Teams.Request.Invite.Role
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Reply.Invite {
        try await self.contract.v1.teams.invite(teamId: self.teamId, FigmaContracts.API.V1.Teams.Request.Invite(emails: emails, role: role))
    }

    public func createFolder(
        name: String,
        sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.CreateFolder.SharingAudienceControl
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Reply.CreateFolder {
        try await self.contract.v1.teams.createFolder(teamId: self.teamId, FigmaContracts.API.V1.Teams.Request.CreateFolder(name: name, sharingAudienceControl: sharingAudienceControl))
    }
}
