public import Figma_Types

extension Figma.Path.V1.Analytics {
    public struct Library: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.Analytics {
    public func library(_ fileKey: String) -> Figma.Path.V1.Analytics.Library { .init(contract: contract, fileKey: fileKey) }
}
