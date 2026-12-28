public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayoutConstraint: Hashable, Sendable, JSON.Coded {
        public var vertical: Figma.LayoutConstraint.Vertical
        public var horizontal: Figma.LayoutConstraint.Horizontal

        public init(vertical: Figma.LayoutConstraint.Vertical, horizontal: Figma.LayoutConstraint.Horizontal) {
            self.vertical = vertical
            self.horizontal = horizontal
        }
    }
}

extension Figma.LayoutConstraint.Vertical {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOP": .top
            case "BOTTOM": .bottom
            case "CENTER": .center
            case "TOP_BOTTOM": .topBottom
            case "SCALE": .scale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top: "TOP"
        case .bottom: "BOTTOM"
        case .center: "CENTER"
        case .topBottom: "TOP_BOTTOM"
        case .scale: "SCALE"
        case .other(let value): value
        }
    }
}

extension Figma.LayoutConstraint.Horizontal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            case "CENTER": .center
            case "LEFT_RIGHT": .leftRight
            case "SCALE": .scale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .center: "CENTER"
        case .leftRight: "LEFT_RIGHT"
        case .scale: "SCALE"
        case .other(let value): value
        }
    }
}

extension Figma.LayoutConstraint {
    public enum Vertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top
        case bottom
        case center
        case topBottom
        case scale
        case other(String)
    }
}

extension Figma.LayoutConstraint {
    public enum Horizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case center
        case leftRight
        case scale
        case other(String)
    }
}
