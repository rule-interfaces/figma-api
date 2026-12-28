public import Figma_Types

extension Figma.Path.V2.Folder {
    public struct Files: Sendable {
        package let contract: FigmaContracts.API
        package let folderId: String
    }
}

extension Figma.Path.V2.Folder {
    public var files: Figma.Path.V2.Folder.Files { .init(contract: contract, folderId: folderId) }
}

extension Figma.Path.V2.Folder.Files {
    public func list(branchData: Bool? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V2.Folders.Files.Reply.List {
        try await self.contract.v2.folders.files.list(folderId: self.folderId, FigmaContracts.API.V2.Folders.Files.Request.ListQuery(branchData: branchData))
    }
}
