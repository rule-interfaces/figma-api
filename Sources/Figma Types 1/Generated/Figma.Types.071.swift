public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogFileRepoEntity: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ActivityLogFileRepoEntity.TypeValue
        public var id: String
        public var name: String
        public var mainFileKey: String

        public init(id: String, name: String, mainFileKey: String) {
            self.id = id
            self.name = name
            self.mainFileKey = mainFileKey
            self.type = .fileRepo
        }

        private init(type: Figma.ActivityLogFileRepoEntity.TypeValue, id: String, name: String, mainFileKey: String) {
            self.type = type
            self.id = id
            self.name = name
            self.mainFileKey = mainFileKey
        }
    }
}

extension Figma.ActivityLogFileRepoEntity.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ActivityLogFileRepoEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRepo = "file_repo"
    }
}
