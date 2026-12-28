public import Coder
import Coder_Macros
public import Figma_Types
public import Figma_Types_1
public import Figma_Types_2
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

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var nodes: FigmaContracts.API.V1.Files.Nodes { get }
            var images: FigmaContracts.API.V1.Files.Images { get }
            var meta: FigmaContracts.API.V1.Files.Meta { get }
            var versions: FigmaContracts.API.V1.Files.Versions { get }
            var comments: FigmaContracts.API.V1.Files.Comments { get }
            var components: FigmaContracts.API.V1.Files.Components { get }
            var componentSets: FigmaContracts.API.V1.Files.ComponentSets { get }
            var styles: FigmaContracts.API.V1.Files.Styles { get }
            var variables: FigmaContracts.API.V1.Files.Variables { get }
            var devResources: FigmaContracts.API.V1.Files.DevResources { get }
            func get(fileKey: String, _ query: FigmaContracts.API.V1.Files.Request.GetQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Reply.Get
            func duplicate(fileKey: String, _ request: FigmaContracts.API.V1.Files.Request.Duplicate) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Reply.Duplicate
        }
    }
}

extension FigmaContracts.API.V1.Files: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        HTTP.Query.form(FigmaContracts.API.V1.Files.Request.GetQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        \.fileKey
        "duplicate"
        HTTP.Body.json(FigmaContracts.API.V1.Files.Request.Duplicate.self)
    }
}

extension FigmaContracts.API.V1.Files {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: String?
        public var ids: String?
        public var depth: Double?
        public var geometry: String?
        public var pluginData: String?
        public var branchData: Bool?

        public init(version: String? = nil, ids: String? = nil, depth: Double? = nil, geometry: String? = nil, pluginData: String? = nil, branchData: Bool? = nil) {
            self.version = version
            self.ids = ids
            self.depth = depth
            self.geometry = geometry
            self.pluginData = pluginData
            self.branchData = branchData
        }
    }
}

extension FigmaContracts.API.V1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var folderId: String

        public init(folderId: String) {
            self.folderId = folderId
        }
    }
}

extension FigmaContracts.API.V1.Files {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var role: FigmaContracts.API.V1.Files.Reply.Get.Role
        @Named("lastModified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("editorType")
        public var editorType: FigmaContracts.API.V1.Files.Reply.Get.EditorType
        public var version: String
        public var document: Figma.DocumentNode
        public var components: [String: Figma.Component]
        @Named("componentSets")
        public var componentSets: [String: Figma.ComponentSet]
        @Named("schemaVersion")
        public var schemaVersion: Double
        public var styles: [String: Figma.Style]
        @Named("thumbnailUrl")
        public var thumbnailUrl: String?
        @Named("linkAccess")
        public var linkAccess: String?
        @Named("mainFileKey")
        public var mainFileKey: String?
        public var branches: [FigmaContracts.API.V1.Files.Reply.Get.Branches]?

        @inline(never)
        public init(
            name: String,
            role: FigmaContracts.API.V1.Files.Reply.Get.Role,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            editorType: FigmaContracts.API.V1.Files.Reply.Get.EditorType,
            version: String,
            document: Figma.DocumentNode,
            components: [String: Figma.Component],
            componentSets: [String: Figma.ComponentSet],
            schemaVersion: Double,
            styles: [String: Figma.Style],
            thumbnailUrl: String? = nil,
            linkAccess: String? = nil,
            mainFileKey: String? = nil,
            branches: [FigmaContracts.API.V1.Files.Reply.Get.Branches]? = nil
        ) {
            self.name = name
            self.role = role
            self.lastModified = lastModified
            self.editorType = editorType
            self.version = version
            self.document = document
            self.components = components
            self.componentSets = componentSets
            self.schemaVersion = schemaVersion
            self.styles = styles
            self.thumbnailUrl = thumbnailUrl
            self.linkAccess = linkAccess
            self.mainFileKey = mainFileKey
            self.branches = branches
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var fileKey: String
        public var name: String
        public var folderId: String
        public var editorType: FigmaContracts.API.V1.Files.Reply.Duplicate.EditorType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(fileKey: String, name: String, folderId: String, editorType: FigmaContracts.API.V1.Files.Reply.Duplicate.EditorType, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.fileKey = fileKey
            self.name = name
            self.folderId = folderId
            self.editorType = editorType
            self.createdAt = createdAt
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply.Get.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "editor": .editor
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .editor: "editor"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply.Get.EditorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "figma": .figma
            case "figjam": .figjam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .figma: "figma"
        case .figjam: "figjam"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply.Get {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case editor
        case viewer
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Reply.Get {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branches: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var thumbnailUrl: String
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(key: String, name: String, thumbnailUrl: String, lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.key = key
            self.name = name
            self.thumbnailUrl = thumbnailUrl
            self.lastModified = lastModified
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply.Duplicate.EditorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "figma": .figma
            case "figjam": .figjam
            case "slides": .slides
            case "buzz": .buzz
            case "make": .make
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .figma: "figma"
        case .figjam: "figjam"
        case .slides: "slides"
        case .buzz: "buzz"
        case .make: "make"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Files.Reply.Duplicate {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case slides
        case buzz
        case make
        case other(String)
    }
}
