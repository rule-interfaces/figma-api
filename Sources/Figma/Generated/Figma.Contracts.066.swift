public import Figma_Types

extension Figma.Path.V1 {
    public struct ComponentSets: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var componentSets: Figma.Path.V1.ComponentSets { .init(contract: contract) }
}
