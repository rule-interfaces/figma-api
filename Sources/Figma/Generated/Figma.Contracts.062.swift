public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V1 {
    public struct Teams: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var teams: Figma.Path.V1.Teams { .init(contract: contract) }
}

extension Figma.Path.V1.Teams {
    public func create(
        name: String,
        sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.Create.SharingAudienceControl,
        description: String? = nil,
        orgDiscoverability: FigmaContracts.API.V1.Teams.Request.Create.OrgDiscoverability? = nil,
        workspaceId: String? = nil
    ) async throws(Figma.Failure) -> Figma.Team {
        try await self.contract.v1.teams.create(
            FigmaContracts.API.V1.Teams.Request.Create(
                name: name,
                sharingAudienceControl: sharingAudienceControl,
                description: description,
                orgDiscoverability: orgDiscoverability,
                workspaceId: workspaceId
            )
        )
    }
}
