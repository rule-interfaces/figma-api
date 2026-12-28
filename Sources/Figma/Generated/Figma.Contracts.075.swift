public import Figma_Types

extension Figma.Path.V1.Analytics {
    public struct Libraries: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1.Analytics {
    public var libraries: Figma.Path.V1.Analytics.Libraries { .init(contract: contract) }
}
