public import Figma_Types
public import Figma_Types_1

extension Figma.Path.V1.File {
    public struct Comments: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
    }
}

extension Figma.Path.V1.File {
    public var comments: Figma.Path.V1.File.Comments { .init(contract: contract, fileKey: fileKey) }
}

extension Figma.Path.V1.File.Comments {
    public func list(asMd: Bool? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reply.List {
        try await self.contract.v1.files.comments.list(fileKey: self.fileKey, FigmaContracts.API.V1.Files.Comments.Request.ListQuery(asMd: asMd))
    }

    public func create(message: String, commentId: String? = nil, clientMeta: FigmaContracts.API.V1.Files.Comments.Request.Create.ClientMeta? = nil) async throws(Figma.Failure) -> Figma.Comment {
        try await self.contract.v1.files.comments.create(fileKey: self.fileKey, FigmaContracts.API.V1.Files.Comments.Request.Create(message: message, commentId: commentId, clientMeta: clientMeta))
    }
}
