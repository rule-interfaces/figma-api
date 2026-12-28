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

extension FigmaContracts.API.V1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var reactions: FigmaContracts.API.V1.Files.Comments.Reactions { get }
            func list(fileKey: String, _ query: FigmaContracts.API.V1.Files.Comments.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reply.List
            func create(fileKey: String, _ request: FigmaContracts.API.V1.Files.Comments.Request.Create) async throws(Figma.Failure) -> Figma.Comment
            func delete(fileKey: String, commentId: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Comments.Reply.Delete
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "comments"
        HTTP.Query.form(FigmaContracts.API.V1.Files.Comments.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        \.fileKey
        "comments"
        HTTP.Body.json(FigmaContracts.API.V1.Files.Comments.Request.Create.self)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/files"
        \.fileKey
        "comments"
        \.commentId
    }
}

extension FigmaContracts.API.V1.Files.Comments {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var asMd: Bool?

        public init(asMd: Bool? = nil) {
            self.asMd = asMd
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var commentId: String?
        public var clientMeta: FigmaContracts.API.V1.Files.Comments.Request.Create.ClientMeta?

        public init(message: String, commentId: String? = nil, clientMeta: FigmaContracts.API.V1.Files.Comments.Request.Create.ClientMeta? = nil) {
            self.message = message
            self.commentId = commentId
            self.clientMeta = clientMeta
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Comments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var comments: [Figma.Comment]

        public init(comments: [Figma.Comment]) {
            self.comments = comments
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Files.Comments.Reply.Delete.Error

        public init(status: Double) {
            self.status = status
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Files.Comments.Reply.Delete.Error) {
            self.status = status
            self.error = error
        }
    }
}

extension FigmaContracts.API.V1.Files.Comments.Request.Create.ClientMeta {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["x", "y", "region_height", "region_width"]) { return .region(try Figma.Region.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["node_id", "node_offset", "region_height", "region_width"]) { return .frameOffsetRegion(try Figma.FrameOffsetRegion.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["x", "y"]) { return .vector(try Figma.Vector.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["node_id", "node_offset"]) { return .frameOffset(try Figma.FrameOffset.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vector(let value): try Figma.Vector.coder.json(value)
                case .frameOffset(let value): try Figma.FrameOffset.coder.json(value)
                case .region(let value): try Figma.Region.coder.json(value)
                case .frameOffsetRegion(let value): try Figma.FrameOffsetRegion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension FigmaContracts.API.V1.Files.Comments.Request.Create {
    public enum ClientMeta: Hashable, Sendable, JSON.Coded {
        indirect case vector(Figma.Vector)
        indirect case frameOffset(Figma.FrameOffset)
        indirect case region(Figma.Region)
        indirect case frameOffsetRegion(Figma.FrameOffsetRegion)
        case other(JSON)
    }
}

extension FigmaContracts.API.V1.Files.Comments.Reply.Delete.Error {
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

extension FigmaContracts.API.V1.Files.Comments.Reply.Delete {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
