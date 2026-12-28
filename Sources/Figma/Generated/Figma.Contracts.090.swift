public import Figma_Types

extension Figma.Path.V1.File {
    public struct Meta: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var meta: Figma.Path.V1.File.Meta { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Meta {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Meta.Reply.Get { try await self.contract.v1.files.meta.get(fileKey: self.fileKey) }
}
