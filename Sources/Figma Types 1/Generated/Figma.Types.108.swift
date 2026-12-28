import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GradientPaint: Hashable, Sendable, JSON.Coded {
        public var type: Figma.GradientPaint.TypeValue
        @Named("gradientHandlePositions")
        public var gradientHandlePositions: [Figma.Vector]
        @Named("gradientStops")
        public var gradientStops: [Figma.ColorStop]
        @Named("blendMode")
        public var blendMode: Figma.GradientPaint.BlendMode
        public var visible: Bool?
        public var opacity: Double?

        public init(
            type: Figma.GradientPaint.TypeValue,
            gradientHandlePositions: [Figma.Vector],
            gradientStops: [Figma.ColorStop],
            blendMode: Figma.GradientPaint.BlendMode,
            visible: Bool? = nil,
            opacity: Double? = nil
        ) {
            self.type = type
            self.gradientHandlePositions = gradientHandlePositions
            self.gradientStops = gradientStops
            self.blendMode = blendMode
            self.visible = visible
            self.opacity = opacity
        }
    }
}

extension Figma.GradientPaint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GRADIENT_LINEAR": .gradientLinear
            case "GRADIENT_RADIAL": .gradientRadial
            case "GRADIENT_ANGULAR": .gradientAngular
            case "GRADIENT_DIAMOND": .gradientDiamond
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gradientLinear: "GRADIENT_LINEAR"
        case .gradientRadial: "GRADIENT_RADIAL"
        case .gradientAngular: "GRADIENT_ANGULAR"
        case .gradientDiamond: "GRADIENT_DIAMOND"
        case .other(let value): value
        }
    }
}

extension Figma.GradientPaint.BlendMode {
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

extension Figma.GradientPaint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gradientLinear
        case gradientRadial
        case gradientAngular
        case gradientDiamond
        case other(String)
    }
}

extension Figma.GradientPaint {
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
