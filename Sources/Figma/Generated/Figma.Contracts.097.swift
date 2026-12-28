public import Figma_Types

extension Figma.Path.V1.File.Variables {
    public struct Local: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File.Variables {
    public var local: Figma.Path.V1.File.Variables.Local { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Variables.Local {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Variables.Local.Reply.Get { try await self.contract.v1.files.variables.local.get(fileKey: self.fileKey) }
}
