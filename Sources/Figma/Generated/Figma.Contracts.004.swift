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
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(fileKey: String, _ query: FigmaContracts.API.V1.Files.Versions.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Versions.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.Files.Versions: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "versions"
        HTTP.Query.form(FigmaContracts.API.V1.Files.Versions.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Versions {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Double?
        public var before: Double?
        public var after: Double?

        public init(pageSize: Double? = nil, before: Double? = nil, after: Double? = nil) {
            self.pageSize = pageSize
            self.before = before
            self.after = after
        }
    }
}

extension FigmaContracts.API.V1.Files.Versions {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var versions: [Figma.Version]
        public var pagination: Figma.ResponsePagination

        public init(versions: [Figma.Version], pagination: Figma.ResponsePagination) {
            self.versions = versions
            self.pagination = pagination
        }
    }
}
