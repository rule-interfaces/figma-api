public import Figma_Types

extension Figma {
    public struct Path: Sendable {
        package let contract: FigmaContracts.API

        public init(_ api: FigmaContracts.API) { contract = api }
    }
}
