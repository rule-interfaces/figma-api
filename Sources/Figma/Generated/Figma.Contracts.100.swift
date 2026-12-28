public import Figma_Types

extension Figma.Path.V1.File {
    public struct Comment: Sendable {
        package let contract: FigmaContracts.API
        package let fileKey: String
        package let commentId: String
    }
}

extension Figma.Path.V1.File {
    public func comment(_ commentId: String) -> Figma.Path.V1.File.Comment { .init(contract: contract, fileKey: fileKey, commentId: commentId) }
}

extension Figma.Path.V1.File.Comment {
    public func delete() async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reply.Delete {
        try await self.contract.v1.files.comments.delete(fileKey: self.fileKey, commentId: self.commentId)
    }
}
