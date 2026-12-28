public import Coder
public import Figma_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension FigmaContracts.API.V2.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(folderId: String, _ query: FigmaContracts.API.V2.Folders.Files.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V2.Folders.Files.Reply.List
        }
    }
}

extension FigmaContracts.API.V2.Folders.Files: HTTP.Interface {}

extension FigmaContracts.API.V2.Folders.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "files"
        HTTP.Query.form(FigmaContracts.API.V2.Folders.Files.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V2.Folders.Files {
    public enum Request {}
}

extension FigmaContracts.API.V2.Folders.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var branchData: Bool?

        public init(branchData: Bool? = nil) {
            self.branchData = branchData
        }
    }
}

extension FigmaContracts.API.V2.Folders.Files {
    public enum Reply {}
}

extension FigmaContracts.API.V2.Folders.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var files: [FigmaContracts.API.V2.Folders.Files.Reply.List.Files]

        public init(name: String, files: [FigmaContracts.API.V2.Folders.Files.Reply.List.Files]) {
            self.name = name
            self.files = files
        }
    }
}

extension FigmaContracts.API.V2.Folders.Files.Reply.List.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branches: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var thumbnailUrl: String?

        public init(key: String, name: String, lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, thumbnailUrl: String? = nil) {
            self.key = key
            self.name = name
            self.lastModified = lastModified
            self.thumbnailUrl = thumbnailUrl
        }
    }
}

extension FigmaContracts.API.V2.Folders.Files.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var thumbnailUrl: String?
        public var branches: [FigmaContracts.API.V2.Folders.Files.Reply.List.Files.Branches]?

        public init(
            key: String,
            name: String,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            thumbnailUrl: String? = nil,
            branches: [FigmaContracts.API.V2.Folders.Files.Reply.List.Files.Branches]? = nil
        ) {
            self.key = key
            self.name = name
            self.lastModified = lastModified
            self.thumbnailUrl = thumbnailUrl
            self.branches = branches
        }
    }
}
