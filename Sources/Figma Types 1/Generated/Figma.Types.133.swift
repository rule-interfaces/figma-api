import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuotoneNoiseEffect: Hashable, Sendable, JSON.Coded {
        @Named("noiseType")
        public let noiseType: Figma.DuotoneNoiseEffect.NoiseType
        @Named("secondaryColor")
        public var secondaryColor: Figma.RGBA
        public let type: Figma.DuotoneNoiseEffect.TypeValue
        public var color: Figma.RGBA
        public var visible: Bool
        @Named("blendMode")
        public var blendMode: Figma.DuotoneNoiseEffect.BlendMode
        @Named("noiseSize")
        public var noiseSize: Double
        public var density: Double

        public init(secondaryColor: Figma.RGBA, color: Figma.RGBA, visible: Bool, blendMode: Figma.DuotoneNoiseEffect.BlendMode, noiseSize: Double, density: Double) {
            self.secondaryColor = secondaryColor
            self.color = color
            self.visible = visible
            self.blendMode = blendMode
            self.noiseSize = noiseSize
            self.density = density
            self.noiseType = .duotone
            self.type = .noise
        }

        private init(
            noiseType: Figma.DuotoneNoiseEffect.NoiseType,
            secondaryColor: Figma.RGBA,
            type: Figma.DuotoneNoiseEffect.TypeValue,
            color: Figma.RGBA,
            visible: Bool,
            blendMode: Figma.DuotoneNoiseEffect.BlendMode,
            noiseSize: Double,
            density: Double
        ) {
            self.noiseType = noiseType
            self.secondaryColor = secondaryColor
            self.type = type
            self.color = color
            self.visible = visible
            self.blendMode = blendMode
            self.noiseSize = noiseSize
            self.density = density
        }
    }
}

extension Figma.DuotoneNoiseEffect.NoiseType {
    public var description: String { rawValue }
}

extension Figma.DuotoneNoiseEffect.TypeValue {
    public var description: String { rawValue }
}

extension Figma.DuotoneNoiseEffect.BlendMode {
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

extension Figma.DuotoneNoiseEffect {
    public enum NoiseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duotone = "DUOTONE"
    }
}

extension Figma.DuotoneNoiseEffect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noise = "NOISE"
    }
}

extension Figma.DuotoneNoiseEffect {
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
