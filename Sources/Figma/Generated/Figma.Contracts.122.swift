public import Figma_Types

extension Figma.Path.V2 {
    public struct Folder: Sendable {
        package let contract: FigmaContracts.API
        package let folderId: String
    }
}

extension Figma.Path.V2 {
    public func folder(_ folderId: String) -> Figma.Path.V2.Folder { .init(contract: contract, folderId: folderId) }
}
