import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentSet: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var description: String
        @Named("documentationLinks")
        public var documentationLinks: [Figma.DocumentationLink]?
        public var remote: Bool?

        public init(key: String, name: String, description: String, documentationLinks: [Figma.DocumentationLink]? = nil, remote: Bool? = nil) {
            self.key = key
            self.name = name
            self.description = description
            self.documentationLinks = documentationLinks
            self.remote = remote
        }
    }
}
