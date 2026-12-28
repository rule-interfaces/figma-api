public import Figma_Types

extension Figma.Path.V1 {
    public struct Analytics: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var analytics: Figma.Path.V1.Analytics { .init(contract: contract) }
}
