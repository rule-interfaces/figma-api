import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolidPaint: Hashable, Sendable, JSON.Coded {
        public let type: Figma.SolidPaint.TypeValue
        public var color: Figma.RGBA
        @Named("blendMode")
        public var blendMode: Figma.SolidPaint.BlendMode
        @Named("boundVariables")
        public var boundVariables: Figma.SolidPaint.BoundVariables?
        public var visible: Bool?
        public var opacity: Double?

        public init(color: Figma.RGBA, blendMode: Figma.SolidPaint.BlendMode, boundVariables: Figma.SolidPaint.BoundVariables? = nil, visible: Bool? = nil, opacity: Double? = nil) {
            self.color = color
            self.blendMode = blendMode
            self.boundVariables = boundVariables
            self.visible = visible
            self.opacity = opacity
            self.type = .solid
        }

        private init(type: Figma.SolidPaint.TypeValue, color: Figma.RGBA, blendMode: Figma.SolidPaint.BlendMode, boundVariables: Figma.SolidPaint.BoundVariables?, visible: Bool?, opacity: Double?) {
            self.type = type
            self.color = color
            self.blendMode = blendMode
            self.boundVariables = boundVariables
            self.visible = visible
            self.opacity = opacity
        }
    }
}

extension Figma.SolidPaint.TypeValue {
    public var description: String { rawValue }
}

extension Figma.SolidPaint.BlendMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASS_THROUGH": .passThrough
            case "NORMAL": .normal
            case "DARKEN": .darken
            case "MULTIPLY": .multiply
            case "LINEAR_BURN": .linearBurn
            case "COLOR_BURN": .colorBurn
            case "LIGHTEN": .lighten
            case "SCREEN": .screen
            case "LINEAR_DODGE": .linearDodge
            case "COLOR_DODGE": .colorDodge
            case "OVERLAY": .overlay
            case "SOFT_LIGHT": .softLight
            case "HARD_LIGHT": .hardLight
            case "DIFFERENCE": .difference
            case "EXCLUSION": .exclusion
            case "HUE": .hue
            case "SATURATION": .saturation
            case "COLOR": .color
            case "LUMINOSITY": .luminosity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passThrough: "PASS_THROUGH"
        case .normal: "NORMAL"
        case .darken: "DARKEN"
        case .multiply: "MULTIPLY"
        case .linearBurn: "LINEAR_BURN"
        case .colorBurn: "COLOR_BURN"
        case .lighten: "LIGHTEN"
        case .screen: "SCREEN"
        case .linearDodge: "LINEAR_DODGE"
        case .colorDodge: "COLOR_DODGE"
        case .overlay: "OVERLAY"
        case .softLight: "SOFT_LIGHT"
        case .hardLight: "HARD_LIGHT"
        case .difference: "DIFFERENCE"
        case .exclusion: "EXCLUSION"
        case .hue: "HUE"
        case .saturation: "SATURATION"
        case .color: "COLOR"
        case .luminosity: "LUMINOSITY"
        case .other(let value): value
        }
    }
}

extension Figma.SolidPaint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case solid = "SOLID"
    }
}

extension Figma.SolidPaint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var color: Figma.VariableAlias?

        public init(color: Figma.VariableAlias? = nil) {
            self.color = color
        }
    }
}

extension Figma.SolidPaint {
    public enum BlendMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passThrough
        case normal
        case darken
        case multiply
        case linearBurn
        case colorBurn
        case lighten
        case screen
        case linearDodge
        case colorDodge
        case overlay
        case softLight
        case hardLight
        case difference
        case exclusion
        case hue
        case saturation
        case color
        case luminosity
        case other(String)
    }
}
