public import Figma_Types

extension Figma.Path.V1 {
    public struct ImagesStep: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1 {
    public func images(_ fileKey: String) -> Figma.Path.V1.ImagesStep { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.ImagesStep {
    public func get(
        ids: String,
        version: String? = nil,
        scale: Double? = nil,
        format: FigmaContracts.API.V1.Images.Request.GetQuery.Format? = nil,
        svgOutlineText: Bool? = nil,
        svgIncludeId: Bool? = nil,
        svgIncludeNodeId: Bool? = nil,
        svgSimplifyStroke: Bool? = nil,
        contentsOnly: Bool? = nil,
        useAbsoluteBounds: Bool? = nil
    ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Images.Reply.Get {
        try await self.contract.v1.images.get(
            fileKey: self.fileKey,
            FigmaContracts.API.V1.Images.Request.GetQuery(
                ids: ids,
                version: version,
                scale: scale,
                format: format,
                svgOutlineText: svgOutlineText,
                svgIncludeId: svgIncludeId,
                svgIncludeNodeId: svgIncludeNodeId,
                svgSimplifyStroke: svgSimplifyStroke,
                contentsOnly: contentsOnly,
                useAbsoluteBounds: useAbsoluteBounds
            )
        )
    }
}
