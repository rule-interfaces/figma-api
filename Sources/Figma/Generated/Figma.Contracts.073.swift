public import Figma_Types

extension Figma.Path.V1 {
    public struct DevResources: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var devResources: Figma.Path.V1.DevResources { .init(contract: contract) }
}

extension Figma.Path.V1.DevResources {
    public func create(devResources: [FigmaContracts.API.V1.DevResources.Request.Create.DevResources]) async throws(Figma.Failure) -> FigmaContracts.API.V1.DevResources.Reply.Create {
        try await self.contract.v1.devResources.create(FigmaContracts.API.V1.DevResources.Request.Create(devResources: devResources))
    }

    public func update(devResources: [FigmaContracts.API.V1.DevResources.Request.Update.DevResources]) async throws(Figma.Failure) -> FigmaContracts.API.V1.DevResources.Reply.Update {
        try await self.contract.v1.devResources.update(FigmaContracts.API.V1.DevResources.Request.Update(devResources: devResources))
    }
}
