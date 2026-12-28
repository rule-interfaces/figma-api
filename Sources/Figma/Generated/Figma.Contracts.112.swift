public import Figma_Types

extension Figma.Path.V1 {
    public struct Component: Sendable {
        package let contract: FigmaContracts.API
        package let key: String
    }
}

extension Figma.Path.V1 {
    public func component(_ key: String) -> Figma.Path.V1.Component { .init(contract: contract, key: key) }
}

extension Figma.Path.V1.Component {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Components.Reply.Get { try await self.contract.v1.components.get(key: self.key) }
}
