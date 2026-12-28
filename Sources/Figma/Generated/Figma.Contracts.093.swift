public import Figma_Types

extension Figma.Path.V1.File {
    public struct Components: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var components: Figma.Path.V1.File.Components { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Components {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Components.Reply.List { try await self.contract.v1.files.components.list(fileKey: self.fileKey) }
}
