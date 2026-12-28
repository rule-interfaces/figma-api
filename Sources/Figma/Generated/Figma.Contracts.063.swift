public import Figma_Types

extension Figma.Path.V1 {
    public struct Projects: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var projects: Figma.Path.V1.Projects { .init(contract: contract) }
}
