public import Figma_Types

extension Figma.Path.V1.File {
    public struct DevResources: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var devResources: Figma.Path.V1.File.DevResources { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.DevResources {
    public func list(nodeIds: String? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.DevResources.Reply.List {
        try await self.contract.v1.files.devResources.list(fileKey: self.fileKey, FigmaContracts.API.V1.Files.DevResources.Request.ListQuery(nodeIds: nodeIds))
    }
}
