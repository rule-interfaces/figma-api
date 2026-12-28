import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectionalTransition: Hashable, Sendable, JSON.Coded {
        public var type: Figma.DirectionalTransition.TypeValue
        public var direction: Figma.DirectionalTransition.Direction
        public var duration: Double
        public var easing: Figma.Easing
        @Named("matchLayers")
        public var matchLayers: Bool?

        public init(type: Figma.DirectionalTransition.TypeValue, direction: Figma.DirectionalTransition.Direction, duration: Double, easing: Figma.Easing, matchLayers: Bool? = nil) {
            self.type = type
            self.direction = direction
            self.duration = duration
            self.easing = easing
            self.matchLayers = matchLayers
        }
    }
}

extension Figma.DirectionalTransition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOVE_IN": .moveIn
            case "MOVE_OUT": .moveOut
            case "PUSH": .push
            case "SLIDE_IN": .slideIn
            case "SLIDE_OUT": .slideOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .moveIn: "MOVE_IN"
        case .moveOut: "MOVE_OUT"
        case .push: "PUSH"
        case .slideIn: "SLIDE_IN"
        case .slideOut: "SLIDE_OUT"
        case .other(let value): value
        }
    }
}

extension Figma.DirectionalTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            case "TOP": .top
            case "BOTTOM": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .top: "TOP"
        case .bottom: "BOTTOM"
        case .other(let value): value
        }
    }
}

extension Figma.DirectionalTransition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case moveIn
        case moveOut
        case push
        case slideIn
        case slideOut
        case other(String)
    }
}

extension Figma.DirectionalTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case top
        case bottom
        case other(String)
    }
}
