import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("overriddenFields")
        public var overriddenFields: [String]

        public init(id: String, overriddenFields: [String]) {
            self.id = id
            self.overriddenFields = overriddenFields
        }
    }
}
