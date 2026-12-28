public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogFileEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogFileEntity.TypeValue
        public var key: String
        public var name: String
        public var editorType: Figma.ActivityLogFileEntity.EditorType
        public var linkAccess: Figma.ActivityLogFileEntity.LinkAccess
        public var protoLinkAccess: Figma.ActivityLogFileEntity.ProtoLinkAccess

        public init(
            key: String,
            name: String,
            editorType: Figma.ActivityLogFileEntity.EditorType,
            linkAccess: Figma.ActivityLogFileEntity.LinkAccess,
            protoLinkAccess: Figma.ActivityLogFileEntity.ProtoLinkAccess
        ) {
            self.key = key
            self.name = name
            self.editorType = editorType
            self.linkAccess = linkAccess
            self.protoLinkAccess = protoLinkAccess
            self.type = .file
        }

        private init(
            type: Figma.ActivityLogFileEntity.TypeValue,
            key: String,
            name: String,
            editorType: Figma.ActivityLogFileEntity.EditorType,
            linkAccess: Figma.ActivityLogFileEntity.LinkAccess,
            protoLinkAccess: Figma.ActivityLogFileEntity.ProtoLinkAccess
        ) {
            self.type = type
            self.key = key
            self.name = name
            self.editorType = editorType
            self.linkAccess = linkAccess
            self.protoLinkAccess = protoLinkAccess
        }
    }
}

extension Figma.ActivityLogFileEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogFileEntity.EditorType {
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

extension Figma.ActivityLogFileEntity.LinkAccess {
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

extension Figma.ActivityLogFileEntity.ProtoLinkAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "view": .view
            case "org_view": .orgView
            case "inherit": .inherit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .view: "view"
        case .orgView: "org_view"
        case .inherit: "inherit"
        case .other(let value): value
        }
    }
}

extension Figma.ActivityLogFileEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Figma.ActivityLogFileEntity {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case other(String)
    }
}

extension Figma.ActivityLogFileEntity {
    public enum LinkAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case edit
        case orgView
        case orgEdit
        case inherit
        case other(String)
    }
}

extension Figma.ActivityLogFileEntity {
    public enum ProtoLinkAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case orgView
        case inherit
        case other(String)
    }
}
