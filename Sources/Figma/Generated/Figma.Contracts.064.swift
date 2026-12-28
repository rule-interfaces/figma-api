public import Figma_Types

extension Figma.Path.V1 {
    public struct Me: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var me: Figma.Path.V1.Me { .init(contract: contract) }
}

extension Figma.Path.V1.Me {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Me.Reply.Get { try await self.contract.v1.me.get() }
}
