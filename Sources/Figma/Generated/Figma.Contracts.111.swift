public import Figma_Types

extension Figma.Path.V1.Project {
    public struct Files: Sendable {
        package let contract: FigmaContracts.API
        package let projectId: String
    }
}

extension Figma.Path.V1.Project {
    public var files: Figma.Path.V1.Project.Files { .init(contract: contract, projectId: projectId) }
}

extension Figma.Path.V1.Project.Files {
    public func list(branchData: Bool? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Projects.Files.Reply.List {
        try await self.contract.v1.projects.files.list(projectId: self.projectId, FigmaContracts.API.V1.Projects.Files.Request.ListQuery(branchData: branchData))
    }
}
