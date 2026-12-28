public import Figma_Types

extension Figma.Path.V1.Analytics.Library {
    public struct Style: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library {
    public var style: Figma.Path.V1.Analytics.Library.Style { .init(contract: contract, fileKey: fileKey) }
}
