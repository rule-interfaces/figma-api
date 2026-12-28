public import Figma_Types

extension Figma.Path.V1.File {
    public struct ComponentSets: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var componentSets: Figma.Path.V1.File.ComponentSets { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.ComponentSets {
    public func list() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.ComponentSets.Reply.List { try await self.contract.v1.files.componentSets.list(fileKey: self.fileKey) }
}
