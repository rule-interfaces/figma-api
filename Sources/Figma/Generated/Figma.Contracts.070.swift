public import Figma_Types

extension Figma.Path.V1 {
    public struct AiUsage: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var aiUsage: Figma.Path.V1.AiUsage { .init(contract: contract) }
}
