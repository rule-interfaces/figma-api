public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogProjectEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogProjectEntity.TypeValue
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .project
        }

        private init(type: Figma.ActivityLogProjectEntity.TypeValue, id: String, name: String) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Figma.ActivityLogProjectEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogProjectEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
