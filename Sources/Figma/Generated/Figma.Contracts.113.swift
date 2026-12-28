public import Figma_Types

extension Figma.Path.V1 {
    public struct ComponentSet: Sendable {
        package let contract: FigmaContracts.API
        package let key: String
    }
}

extension Figma.Path.V1 {
    public func componentSet(_ key: String) -> Figma.Path.V1.ComponentSet { .init(contract: contract, key: key) }
}

extension Figma.Path.V1.ComponentSet {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.ComponentSets.Reply.Get { try await self.contract.v1.componentSets.get(key: self.key) }
}
