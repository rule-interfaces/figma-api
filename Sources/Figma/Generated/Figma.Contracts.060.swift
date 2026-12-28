public import Figma_Types

extension Figma.Path.V1 {
    public struct Files: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var files: Figma.Path.V1.Files { .init(contract: contract) }
}
