import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Easing: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Easing.TypeValue
        @Named("easingFunctionCubicBezier")
        public var easingFunctionCubicBezier: Figma.Easing.EasingFunctionCubicBezier?
        @Named("easingFunctionSpring")
        public var easingFunctionSpring: Figma.Easing.EasingFunctionSpring?

        public init(type: Figma.Easing.TypeValue, easingFunctionCubicBezier: Figma.Easing.EasingFunctionCubicBezier? = nil, easingFunctionSpring: Figma.Easing.EasingFunctionSpring? = nil) {
            self.type = type
            self.easingFunctionCubicBezier = easingFunctionCubicBezier
            self.easingFunctionSpring = easingFunctionSpring
        }
    }
}

extension Figma.Easing.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EASE_IN": .easeIn
            case "EASE_OUT": .easeOut
            case "EASE_IN_AND_OUT": .easeInAndOut
            case "LINEAR": .linear
            case "EASE_IN_BACK": .easeInBack
            case "EASE_OUT_BACK": .easeOutBack
            case "EASE_IN_AND_OUT_BACK": .easeInAndOutBack
            case "CUSTOM_CUBIC_BEZIER": .customCubicBezier
            case "GENTLE": .gentle
            case "QUICK": .quick
            case "BOUNCY": .bouncy
            case "SLOW": .slow
            case "CUSTOM_SPRING": .customSpring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .easeIn: "EASE_IN"
        case .easeOut: "EASE_OUT"
        case .easeInAndOut: "EASE_IN_AND_OUT"
        case .linear: "LINEAR"
        case .easeInBack: "EASE_IN_BACK"
        case .easeOutBack: "EASE_OUT_BACK"
        case .easeInAndOutBack: "EASE_IN_AND_OUT_BACK"
        case .customCubicBezier: "CUSTOM_CUBIC_BEZIER"
        case .gentle: "GENTLE"
        case .quick: "QUICK"
        case .bouncy: "BOUNCY"
        case .slow: "SLOW"
        case .customSpring: "CUSTOM_SPRING"
        case .other(let value): value
        }
    }
}

extension Figma.Easing {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case easeIn
        case easeOut
        case easeInAndOut
        case linear
        case easeInBack
        case easeOutBack
        case easeInAndOutBack
        case customCubicBezier
        case gentle
        case quick
        case bouncy
        case slow
        case customSpring
        case other(String)
    }
}

extension Figma.Easing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EasingFunctionCubicBezier: Hashable, Sendable, JSON.Coded {
        public var x1: Double
        public var y1: Double
        public var x2: Double
        public var y2: Double

        public init(x1: Double, y1: Double, x2: Double, y2: Double) {
            self.x1 = x1
            self.y1 = y1
            self.x2 = x2
            self.y2 = y2
        }
    }
}

extension Figma.Easing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EasingFunctionSpring: Hashable, Sendable, JSON.Coded {
        public var mass: Double
        public var stiffness: Double
        public var damping: Double

        public init(mass: Double, stiffness: Double, damping: Double) {
            self.mass = mass
            self.stiffness = stiffness
            self.damping = damping
        }
    }
}
