public import Figma_Types

extension Figma.Path.V2 {
    public struct Teams: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V2 {
    public var teams: Figma.Path.V2.Teams { .init(contract: contract) }
}
