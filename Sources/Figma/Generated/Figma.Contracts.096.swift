public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V1.File {
    public struct Variables: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var variables: Figma.Path.V1.File.Variables { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Variables {
    public func update(
        variableCollections: [Figma.VariableCollectionChange]? = nil,
        variableModes: [Figma.VariableModeChange]? = nil,
        variables: [Figma.VariableChange]? = nil,
        variableModeValues: [Figma.VariableModeValue]? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Variables.Reply.Update {
        try await self.contract.v1.files.variables.update(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Files.Variables.Request.Update(variableCollections: variableCollections, variableModes: variableModes, variables: variables, variableModeValues: variableModeValues)
        )
    }
}
