public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleTransition: Hashable, Sendable, JSON.Coded {
        public var type: Figma.SimpleTransition.TypeValue
        public var duration: Double
        public var easing: Figma.Easing

        public init(type: Figma.SimpleTransition.TypeValue, duration: Double, easing: Figma.Easing) {
            self.type = type
            self.duration = duration
            self.easing = easing
        }
    }
}

extension Figma.SimpleTransition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISSOLVE": .dissolve
            case "SMART_ANIMATE": .smartAnimate
            case "SCROLL_ANIMATE": .scrollAnimate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dissolve: "DISSOLVE"
        case .smartAnimate: "SMART_ANIMATE"
        case .scrollAnimate: "SCROLL_ANIMATE"
        case .other(let value): value
        }
    }
}

extension Figma.SimpleTransition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dissolve
        case smartAnimate
        case scrollAnimate
        case other(String)
    }
}
