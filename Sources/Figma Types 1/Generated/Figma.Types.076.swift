public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogPluginEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogPluginEntity.TypeValue
        public var id: String
        public var name: String
        public var editorType: Figma.ActivityLogPluginEntity.EditorType

        public init(id: String, name: String, editorType: Figma.ActivityLogPluginEntity.EditorType) {
            self.id = id
            self.name = name
            self.editorType = editorType
            self.type = .plugin
        }

        private init(type: Figma.ActivityLogPluginEntity.TypeValue, id: String, name: String, editorType: Figma.ActivityLogPluginEntity.EditorType) {
            self.type = type
            self.id = id
            self.name = name
            self.editorType = editorType
        }
    }
}

extension Figma.ActivityLogPluginEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogPluginEntity.EditorType {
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

extension Figma.ActivityLogPluginEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plugin
    }
}

extension Figma.ActivityLogPluginEntity {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case other(String)
    }
}
