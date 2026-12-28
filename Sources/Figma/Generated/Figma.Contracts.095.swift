public import Figma_Types

extension Figma.Path.V1.File {
    public struct Styles: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var styles: Figma.Path.V1.File.Styles { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Styles {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Styles.Reply.List { try await self.contract.v1.files.styles.list(fileKey: self.fileKey) }
}
