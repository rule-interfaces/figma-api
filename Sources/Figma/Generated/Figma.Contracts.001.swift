public import Coder
import Coder_Macros
public import Figma_Types
public import Figma_Types_1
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

extension FigmaContracts.API.V1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func get(fileKey: String, _ query: FigmaContracts.API.V1.Files.Nodes.Request.GetQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Nodes.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Files.Nodes: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Nodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "nodes"
        HTTP.Query.form(FigmaContracts.API.V1.Files.Nodes.Request.GetQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.Nodes {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: String
        public var version: String?
        public var depth: Double?
        public var geometry: String?
        public var pluginData: String?

        public init(ids: String, version: String? = nil, depth: Double? = nil, geometry: String? = nil, pluginData: String? = nil) {
            self.ids = ids
            self.version = version
            self.depth = depth
            self.geometry = geometry
            self.pluginData = pluginData
        }
    }
}

extension FigmaContracts.API.V1.Files.Nodes {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Nodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var role: FigmaContracts.API.V1.Files.Nodes.Reply.Get.Role
        @Named("lastModified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("editorType")
        public var editorType: FigmaContracts.API.V1.Files.Nodes.Reply.Get.EditorType
        @Named("thumbnailUrl")
        public var thumbnailUrl: String
        public var version: String
        public var nodes: [String: FigmaContracts.API.V1.Files.Nodes.Reply.Get.Nodes]

        public init(
            name: String,
            role: FigmaContracts.API.V1.Files.Nodes.Reply.Get.Role,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            editorType: FigmaContracts.API.V1.Files.Nodes.Reply.Get.EditorType,
            thumbnailUrl: String,
            version: String,
            nodes: [String: FigmaContracts.API.V1.Files.Nodes.Reply.Get.Nodes]
        ) {
            self.name = name
            self.role = role
            self.lastModified = lastModified
            self.editorType = editorType
            self.thumbnailUrl = thumbnailUrl
            self.version = version
            self.nodes = nodes
        }
    }
}

extension FigmaContracts.API.V1.Files.Nodes.Reply.Get.Role {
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

extension FigmaContracts.API.V1.Files.Nodes.Reply.Get.EditorType {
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

extension FigmaContracts.API.V1.Files.Nodes.Reply.Get {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case editor
        case viewer
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Nodes.Reply.Get {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Nodes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nodes: Hashable, Sendable, JSON.Coded {
        public var document: Figma.Node
        public var components: [String: Figma.Component]
        @Named("componentSets")
        public var componentSets: [String: Figma.ComponentSet]
        @Named("schemaVersion")
        public var schemaVersion: Double
        public var styles: [String: Figma.Style]

        public init(document: Figma.Node, components: [String: Figma.Component], componentSets: [String: Figma.ComponentSet], schemaVersion: Double, styles: [String: Figma.Style]) {
            self.document = document
            self.components = components
            self.componentSets = componentSets
            self.schemaVersion = schemaVersion
            self.styles = styles
        }
    }
}
