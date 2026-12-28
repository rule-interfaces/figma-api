public import Figma_Types

extension Figma.Path.V1.File {
    public struct DevResource: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
        package let devResourceId: String
    }
}

extension Figma.Path.V1.File {
    public func devResource(_ devResourceId: String) -> Figma.Path.V1.File.DevResource { .init(contract: contract, fileKey: fileKey, devResourceId: devResourceId) }
}

extension Figma.Path.V1.File.DevResource {
    public func delete() async throws(Figma.Failure) { try await self.contract.v1.files.devResources.delete(fileKey: self.fileKey, devResourceId: self.devResourceId) }
}
