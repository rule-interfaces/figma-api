public import Figma_Types

extension Figma.Path.V1.File.Variables {
    public struct Published: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File.Variables {
    public var published: Figma.Path.V1.File.Variables.Published { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Variables.Published {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Variables.Published.Reply.Get { try await self.contract.v1.files.variables.published.get(fileKey: self.fileKey) }
}
