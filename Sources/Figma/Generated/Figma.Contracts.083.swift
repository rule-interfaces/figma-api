public import Figma_Types

extension Figma.Path.V1.Analytics.Library {
    public struct Variable: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library {
    public var variable: Figma.Path.V1.Analytics.Library.Variable { .init(contract: contract, fileKey: fileKey) }
}
