import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultitoneNoiseEffect: Hashable, Sendable, JSON.Coded {
        @Named("noiseType")
        public let noiseType: Figma.MultitoneNoiseEffect.NoiseType
        public var opacity: Double
        public let type: Figma.MultitoneNoiseEffect.TypeValue
        public var color: Figma.RGBA
        public var visible: Bool
        @Named("blendMode")
        public var blendMode: Figma.MultitoneNoiseEffect.BlendMode
        @Named("noiseSize")
        public var noiseSize: Double
        public var density: Double

        public init(opacity: Double, color: Figma.RGBA, visible: Bool, blendMode: Figma.MultitoneNoiseEffect.BlendMode, noiseSize: Double, density: Double) {
            self.opacity = opacity
            self.color = color
            self.visible = visible
            self.blendMode = blendMode
            self.noiseSize = noiseSize
            self.density = density
            self.noiseType = .multitone
            self.type = .noise
        }

        private init(
            noiseType: Figma.MultitoneNoiseEffect.NoiseType,
            opacity: Double,
            type: Figma.MultitoneNoiseEffect.TypeValue,
            color: Figma.RGBA,
            visible: Bool,
            blendMode: Figma.MultitoneNoiseEffect.BlendMode,
            noiseSize: Double,
            density: Double
        ) {
            self.noiseType = noiseType
            self.opacity = opacity
            self.type = type
            self.color = color
            self.visible = visible
            self.blendMode = blendMode
            self.noiseSize = noiseSize
            self.density = density
        }
    }
}

extension Figma.MultitoneNoiseEffect.NoiseType {
    public var description: String { rawValue }
}

extension Figma.MultitoneNoiseEffect.TypeValue {
    public var description: String { rawValue }
}

extension Figma.MultitoneNoiseEffect.BlendMode {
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

extension Figma.MultitoneNoiseEffect {
    public enum NoiseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multitone = "MULTITONE"
    }
}

extension Figma.MultitoneNoiseEffect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noise = "NOISE"
    }
}

extension Figma.MultitoneNoiseEffect {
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
