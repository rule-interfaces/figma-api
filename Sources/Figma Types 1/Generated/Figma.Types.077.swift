public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogWidgetEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogWidgetEntity.TypeValue
        public var id: String
        public var name: String
        public var editorType: Figma.ActivityLogWidgetEntity.EditorType

        public init(id: String, name: String, editorType: Figma.ActivityLogWidgetEntity.EditorType) {
            self.id = id
            self.name = name
            self.editorType = editorType
            self.type = .widget
        }

        private init(type: Figma.ActivityLogWidgetEntity.TypeValue, id: String, name: String, editorType: Figma.ActivityLogWidgetEntity.EditorType) {
            self.type = type
            self.id = id
            self.name = name
            self.editorType = editorType
        }
    }
}

extension Figma.ActivityLogWidgetEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogWidgetEntity.EditorType {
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

extension Figma.ActivityLogWidgetEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case widget
    }
}

extension Figma.ActivityLogWidgetEntity {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case figma
        case figjam
        case other(String)
    }
}
