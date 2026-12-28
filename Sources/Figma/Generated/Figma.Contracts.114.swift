public import Figma_Types

extension Figma.Path.V1 {
    public struct Style: Sendable {
        package let contract: FigmaContracts.API
        package let key: String
    }
}

extension Figma.Path.V1 {
    public func style(_ key: String) -> Figma.Path.V1.Style { .init(contract: contract, key: key) }
}

extension Figma.Path.V1.Style {
    public func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Styles.Reply.Get { try await self.contract.v1.styles.get(key: self.key) }
}
