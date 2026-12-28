public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogOrgEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogOrgEntity.TypeValue
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .org
        }

        private init(type: Figma.ActivityLogOrgEntity.TypeValue, id: String, name: String) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Figma.ActivityLogOrgEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogOrgEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case org
    }
}
