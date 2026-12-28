public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCursor: Hashable, Sendable, JSON.Coded {
        public var before: Double?
        public var after: Double?

        public init(before: Double? = nil, after: Double? = nil) {
            self.before = before
            self.after = after
        }
    }
}
