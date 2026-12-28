public import Figma_Types

extension Figma.Path {
    public struct V1: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path {
    public var v1: Figma.Path.V1 { .init(contract: contract) }
}
