public import Figma_Types

extension Figma.Path.V2 {
    public struct Team: Sendable {
        package let contract: FigmaContracts.API
        package let teamId: String
    }
}

extension Figma.Path.V2 {
    public func team(_ teamId: String) -> Figma.Path.V2.Team { .init(contract: contract, teamId: teamId) }
}
