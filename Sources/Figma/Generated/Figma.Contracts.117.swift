public import Figma_Types

extension Figma.Path.V2 {
    public struct Folders: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V2 {
    public var folders: Figma.Path.V2.Folders { .init(contract: contract) }
}
