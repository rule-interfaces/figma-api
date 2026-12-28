public import Figma_Types

extension Figma.Path.V1.File {
    public struct Images: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var images: Figma.Path.V1.File.Images { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Images {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Images.Reply.Get { try await self.contract.v1.files.images.get(fileKey: self.fileKey) }
}
