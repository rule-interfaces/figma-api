public import Figma_Types

extension Figma.Path.V1 {
    public struct Project: Sendable {
        package let contract: FigmaContracts.API
        package let projectId: String
    }
}

extension Figma.Path.V1 {
    public func project(_ projectId: String) -> Figma.Path.V1.Project { .init(contract: contract, projectId: projectId) }
}
