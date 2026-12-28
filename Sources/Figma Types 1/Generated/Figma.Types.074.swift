public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogWorkspaceEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogWorkspaceEntity.TypeValue
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .workspace
        }

        private init(type: Figma.ActivityLogWorkspaceEntity.TypeValue, id: String, name: String) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Figma.ActivityLogWorkspaceEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogWorkspaceEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workspace
    }
}
