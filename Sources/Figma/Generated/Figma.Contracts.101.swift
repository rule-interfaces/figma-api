public import Figma_Types

extension Figma.Path.V1.File.Comment {
    public struct Reactions: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
        package let commentId: String
    }
}

extension Figma.Path.V1.File.Comment {
    public var reactions: Figma.Path.V1.File.Comment.Reactions { .init(contract: contract, fileKey: fileKey, commentId: commentId) }
}

extension Figma.Path.V1.File.Comment.Reactions {
    public func list(cursor: String? = nil) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.List {
        try await self.contract.v1.files.comments.reactions.list(fileKey: self.fileKey, commentId: self.commentId, FigmaContracts.API.V1.Files.Comments.Reactions.Request.ListQuery(cursor: cursor))
    }

    public func create(emoji: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create {
        try await self.contract.v1.files.comments.reactions.create(fileKey: self.fileKey, commentId: self.commentId, FigmaContracts.API.V1.Files.Comments.Reactions.Request.Create(emoji: emoji))
    }

    public func delete(emoji: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete {
        try await self.contract.v1.files.comments.reactions.delete(fileKey: self.fileKey, commentId: self.commentId, FigmaContracts.API.V1.Files.Comments.Reactions.Request.DeleteQuery(emoji: emoji))
    }
}
