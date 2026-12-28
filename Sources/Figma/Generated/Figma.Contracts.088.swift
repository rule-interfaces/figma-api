public import Figma_Types

extension Figma.Path.V1.File {
    public struct Nodes: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var nodes: Figma.Path.V1.File.Nodes { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Nodes {
    public func get(
        ids: String,
        version: String? = nil,
        depth: Double? = nil,
        geometry: String? = nil,
        pluginData: String? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Nodes.Reply.Get {
        try await self.contract.v1.files.nodes.get(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Files.Nodes.Request.GetQuery(ids: ids, version: version, depth: depth, geometry: geometry, pluginData: pluginData)
        )
    }
}
