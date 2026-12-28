public import Figma_Types

extension Figma.Path.V2.Folder {
    public struct Folders: Sendable {
        package let contract: FigmaContracts.API
        package let folderId: String
    }
}

extension Figma.Path.V2.Folder {
    public var folders: Figma.Path.V2.Folder.Folders { .init(contract: contract, folderId: folderId) }
}

extension Figma.Path.V2.Folder.Folders {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V2.Folders.Folders.Reply.List { try await self.contract.v2.folders.folders.list(folderId: self.folderId) }
}
