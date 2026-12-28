public import Figma_Types

extension Figma.Path.V1 {
    public struct File: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1 {
    public func file(_ fileKey: String) -> Figma.Path.V1.File { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File {
    public func get(
        version: String? = nil,
        ids: String? = nil,
        depth: Double? = nil,
        geometry: String? = nil,
        pluginData: String? = nil,
        branchData: Bool? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Reply.Get {
        try await self.contract.v1.files.get(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Files.Request.GetQuery(version: version, ids: ids, depth: depth, geometry: geometry, pluginData: pluginData, branchData: branchData)
        )
    }

    public func duplicate(folderId: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Reply.Duplicate {
        try await self.contract.v1.files.duplicate(fileKey: self.fileKey, FigmaContracts.API.V1.Files.Request.Duplicate(folderId: folderId))
    }
}
