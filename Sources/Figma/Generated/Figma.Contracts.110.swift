public import Figma_Types

extension Figma.Path.V1.Project {
    public struct Meta: Sendable {
        package let contract: FigmaContracts.API
        package let projectId: String
    }
}

extension Figma.Path.V1.Project {
    public var meta: Figma.Path.V1.Project.Meta { .init(contract: contract, projectId: projectId) }
}

extension Figma.Path.V1.Project.Meta {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Projects.Meta.Reply.Get { try await self.contract.v1.projects.meta.get(projectId: self.projectId) }
}
