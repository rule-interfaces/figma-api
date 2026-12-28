public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogUserEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogUserEntity.TypeValue
        public var id: String
        public var name: String
        public var email: String

        public init(id: String, name: String, email: String) {
            self.id = id
            self.name = name
            self.email = email
            self.type = .user
        }

        private init(type: Figma.ActivityLogUserEntity.TypeValue, id: String, name: String, email: String) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
        }
    }
}

extension Figma.ActivityLogUserEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogUserEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
