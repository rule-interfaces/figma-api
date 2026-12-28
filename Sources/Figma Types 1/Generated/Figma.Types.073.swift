public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogTeamEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogTeamEntity.TypeValue
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .team
        }

        private init(type: Figma.ActivityLogTeamEntity.TypeValue, id: String, name: String) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Figma.ActivityLogTeamEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogTeamEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
