public import Figma_Types

extension Figma.Path.V1 {
    public struct Images: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var images: Figma.Path.V1.Images { .init(contract: contract) }
}
