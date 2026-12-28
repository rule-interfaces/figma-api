public import Figma_Types

extension Figma.Path {
    public struct V2: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path {
    public var v2: Figma.Path.V2 { .init(contract: contract) }
}
