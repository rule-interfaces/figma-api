public import Figma_Types

extension Figma.Path.V1 {
    public struct Styles: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var styles: Figma.Path.V1.Styles { .init(contract: contract) }
}
