import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathValue: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Named("windingRule")
        public var windingRule: Figma.PathValue.WindingRule
        @Named("overrideID")
        public var overrideId: Double?

        public init(path: String, windingRule: Figma.PathValue.WindingRule, overrideId: Double? = nil) {
            self.path = path
            self.windingRule = windingRule
            self.overrideId = overrideId
        }
    }
}

extension Figma.PathValue.WindingRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONZERO": .nonzero
            case "EVENODD": .evenodd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonzero: "NONZERO"
        case .evenodd: "EVENODD"
        case .other(let value): value
        }
    }
}

extension Figma.PathValue {
    public enum WindingRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonzero
        case evenodd
        case other(String)
    }
}
