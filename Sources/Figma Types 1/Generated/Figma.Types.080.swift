public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperLogResource: Hashable, Sendable, JSON.Coded {
        public var orgId: String
        public var idOrKey: String?
        public var name: String?
        public var type: Figma.DeveloperLogResource.TypeValue?

        public init(orgId: String, idOrKey: String? = nil, name: String? = nil, type: Figma.DeveloperLogResource.TypeValue? = nil) {
            self.orgId = orgId
            self.idOrKey = idOrKey
            self.name = name
            self.type = type
        }
    }
}

extension Figma.DeveloperLogResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "team": .team
            case "project": .project
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .team: "team"
        case .project: "project"
        case .other(let value): value
        }
    }
}

extension Figma.DeveloperLogResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case team
        case project
        case other(String)
    }
}
