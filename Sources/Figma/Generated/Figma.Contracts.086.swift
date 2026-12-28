public import Figma_Types

extension Figma.Path.V1 {
    public struct Oembed: Sendable {
        package let contract: FigmaContracts.API
    }
}

extension Figma.Path.V1 {
    public var oembed: Figma.Path.V1.Oembed { .init(contract: contract) }
}

extension Figma.Path.V1.Oembed {
    public func get(url: String, maxwidth: Int64? = nil, maxheight: Int64? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Oembed.Reply.Get {
        try await self.contract.v1.oembed.get(FigmaContracts.API.V1.Oembed.Request.GetQuery(url: url, maxwidth: maxwidth, maxheight: maxheight))
    }
}
