public import Figma_Types

extension Figma.Path.V1.Analytics.Library {
    public struct Component: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics.Library {
    public var component: Figma.Path.V1.Analytics.Library.Component { .init(contract: contract, fileKey: fileKey) }
}
