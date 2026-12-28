public import Figma_Types

extension Figma.Path.V1 {
    public struct Components: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var components: Figma.Path.V1.Components { .init(contract: contract) }
}
