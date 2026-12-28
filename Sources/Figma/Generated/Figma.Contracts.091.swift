public import Figma_Types

extension Figma.Path.V1.File {
    public struct Versions: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var versions: Figma.Path.V1.File.Versions { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Versions {
    public func list(pageSize: Double? = nil, before: Double? = nil, after: Double? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Versions.Reply.List {
        try await self.contract.v1.files.versions.list(fileKey: self.fileKey, FigmaContracts.API.V1.Files.Versions.Request.ListQuery(pageSize: pageSize, before: before, after: after))
    }
}
