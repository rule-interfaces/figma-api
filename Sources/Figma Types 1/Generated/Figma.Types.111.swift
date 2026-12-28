public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraint: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Constraint.TypeValue
        public var value: Double

        public init(type: Figma.Constraint.TypeValue, value: Double) {
            self.type = type
            self.value = value
        }
    }
}

extension Figma.Constraint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCALE": .scale
            case "WIDTH": .width
            case "HEIGHT": .height
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scale: "SCALE"
        case .width: "WIDTH"
        case .height: "HEIGHT"
        case .other(let value): value
        }
    }
}

extension Figma.Constraint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scale
        case width
        case height
        case other(String)
    }
}
