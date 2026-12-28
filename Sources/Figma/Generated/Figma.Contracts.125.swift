public import Figma_Types

extension Figma.Path.V2.Folder {
    public struct Meta: Sendable {
        package let contract: FigmaContracts.API
        package let folderId: String
    }
}

extension Figma.Path.V2.Folder {
    public var meta: Figma.Path.V2.Folder.Meta { .init(contract: contract, folderId: folderId) }
}

extension Figma.Path.V2.Folder.Meta {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V2.Folders.Meta.Reply.Get { try await self.contract.v2.folders.meta.get(folderId: self.folderId) }
}
