import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Style: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var description: String
        public var remote: Bool
        @Named("styleType")
        public var styleType: Figma.Style.StyleType

        public init(key: String, name: String, description: String, remote: Bool, styleType: Figma.Style.StyleType) {
            self.key = key
            self.name = name
            self.description = description
            self.remote = remote
            self.styleType = styleType
        }
    }
}

extension Figma.Style.StyleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILL": .fill
            case "TEXT": .text
            case "EFFECT": .effect
            case "GRID": .grid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "FILL"
        case .text: "TEXT"
        case .effect: "EFFECT"
        case .grid: "GRID"
        case .other(let value): value
        }
    }
}

extension Figma.Style {
    public enum StyleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case text
        case effect
        case grid
        case other(String)
    }
}
