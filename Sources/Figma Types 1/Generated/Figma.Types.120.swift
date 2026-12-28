public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceSwapPreferredValue: Hashable, Sendable, JSON.Coded {
        public var type: Figma.InstanceSwapPreferredValue.TypeValue
        public var key: String

        public init(type: Figma.InstanceSwapPreferredValue.TypeValue, key: String) {
            self.type = type
            self.key = key
        }
    }
}

extension Figma.InstanceSwapPreferredValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPONENT": .component
            case "COMPONENT_SET": .componentSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .component: "COMPONENT"
        case .componentSet: "COMPONENT_SET"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceSwapPreferredValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case component
        case componentSet
        case other(String)
    }
}
