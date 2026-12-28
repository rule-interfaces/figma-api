public import Figma_Types
public import Figma_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1.Files.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reactions: Reactions.Interface, Sendable {
        public protocol Interface {
            func list(
                fileKey: String,
                commentId: String,
                _ query: FigmaContracts.API.V1.Files.Comments.Reactions.Request.ListQuery
            ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.List
            func create(
                fileKey: String,
                commentId: String,
                _ request: FigmaContracts.API.V1.Files.Comments.Reactions.Request.Create
            ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create
            func delete(
                fileKey: String,
                commentId: String,
                _ query: FigmaContracts.API.V1.Files.Comments.Reactions.Request.DeleteQuery
            ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Comments.Reactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "comments"
        \.commentId
        "reactions"
        HTTP.Query.form(FigmaContracts.API.V1.Files.Comments.Reactions.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        \.fileKey
        "comments"
        \.commentId
        "reactions"
        HTTP.Body.json(FigmaContracts.API.V1.Files.Comments.Reactions.Request.Create.self)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/files"
        \.fileKey
        "comments"
        \.commentId
        "reactions"
        HTTP.Query.form(FigmaContracts.API.V1.Files.Comments.Reactions.Request.DeleteQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emoji: String

        public init(emoji: String) {
            self.emoji = emoji
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var emoji: String

        public init(emoji: String) {
            self.emoji = emoji
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var reactions: [Figma.Reaction]
        public var pagination: Figma.ResponsePagination

        public init(reactions: [Figma.Reaction], pagination: Figma.ResponsePagination) {
            self.reactions = reactions
            self.pagination = pagination
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create.Error

        public init(status: Double) {
            self.status = status
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create.Error) {
            self.status = status
            self.error = error
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete.Error

        public init(status: Double) {
            self.status = status
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete.Error) {
            self.status = status
            self.error = error
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create.Error {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Create {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete.Error {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reactions.Reply.Delete {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
