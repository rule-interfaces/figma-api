public import Coder
import Coder_Macros
public import Figma_Types
public import Figma_Types_1
public import HTTP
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
    public struct Meta: Meta.Interface, Sendable {
        public protocol Interface {
            func get(fileKey: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Meta.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Files.Meta: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Meta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "meta"
    }
}

extension FigmaContracts.API.V1.Files.Meta {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Meta.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var file: FigmaContracts.API.V1.Files.Meta.Reply.Get.File

        public init(file: FigmaContracts.API.V1.Files.Meta.Reply.Get.File) {
            self.file = file
        }
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File.EditorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "figma": .figma
            case "figjam": .figjam
            case "slides": .slides
            case "buzz": .buzz
            case "sites": .sites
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
        case .sites: "sites"
        case .make: "make"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File.Role {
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

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File.LinkAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "view": .view
            case "edit": .edit
            case "org_view": .orgView
            case "org_edit": .orgEdit
            case "inherit": .inherit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .view: "view"
        case .edit: "edit"
        case .orgView: "org_view"
        case .orgEdit: "org_edit"
        case .inherit: "inherit"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case slides
        case buzz
        case sites
        case make
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case editor
        case viewer
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get.File {
    public enum LinkAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case edit
        case orgView
        case orgEdit
        case inherit
        case other(String)
    }
}

extension FigmaContracts.API.V1.Files.Meta.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var lastTouchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creator: Figma.User
        @Named("editorType")
        public var editorType: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.EditorType
        public var folderName: String?
        public var lastTouchedBy: Figma.User?
        public var thumbnailUrl: String?
        public var role: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.Role?
        public var linkAccess: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.LinkAccess?
        public var url: String?
        public var version: String?

        public init(
            name: String,
            lastTouchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creator: Figma.User,
            editorType: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.EditorType,
            folderName: String? = nil,
            lastTouchedBy: Figma.User? = nil,
            thumbnailUrl: String? = nil,
            role: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.Role? = nil,
            linkAccess: FigmaContracts.API.V1.Files.Meta.Reply.Get.File.LinkAccess? = nil,
            url: String? = nil,
            version: String? = nil
        ) {
            self.name = name
            self.lastTouchedAt = lastTouchedAt
            self.creator = creator
            self.editorType = editorType
            self.folderName = folderName
            self.lastTouchedBy = lastTouchedBy
            self.thumbnailUrl = thumbnailUrl
            self.role = role
            self.linkAccess = linkAccess
            self.url = url
            self.version = version
        }
    }
}
