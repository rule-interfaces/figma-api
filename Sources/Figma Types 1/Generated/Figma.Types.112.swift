import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropShadowEffect: Hashable, Sendable, JSON.Coded {
        public let type: Figma.DropShadowEffect.TypeValue
        @Named("showShadowBehindNode")
        public var showShadowBehindNode: Bool
        public var color: Figma.RGBA
        @Named("blendMode")
        public var blendMode: Figma.DropShadowEffect.BlendMode
        public var offset: Figma.Vector
        public var radius: Double
        public var visible: Bool
        public var spread: Double?
        @Named("boundVariables")
        public var boundVariables: Figma.DropShadowEffect.BoundVariables?

        public init(
            showShadowBehindNode: Bool,
            color: Figma.RGBA,
            blendMode: Figma.DropShadowEffect.BlendMode,
            offset: Figma.Vector,
            radius: Double,
            visible: Bool,
            spread: Double? = nil,
            boundVariables: Figma.DropShadowEffect.BoundVariables? = nil
        ) {
            self.showShadowBehindNode = showShadowBehindNode
            self.color = color
            self.blendMode = blendMode
            self.offset = offset
            self.radius = radius
            self.visible = visible
            self.spread = spread
            self.boundVariables = boundVariables
            self.type = .dropShadow
        }

        private init(
            type: Figma.DropShadowEffect.TypeValue,
            showShadowBehindNode: Bool,
            color: Figma.RGBA,
            blendMode: Figma.DropShadowEffect.BlendMode,
            offset: Figma.Vector,
            radius: Double,
            visible: Bool,
            spread: Double?,
            boundVariables: Figma.DropShadowEffect.BoundVariables?
        ) {
            self.type = type
            self.showShadowBehindNode = showShadowBehindNode
            self.color = color
            self.blendMode = blendMode
            self.offset = offset
            self.radius = radius
            self.visible = visible
            self.spread = spread
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.DropShadowEffect.TypeValue {
    public var description: String { rawValue }
}

extension Figma.DropShadowEffect.BlendMode {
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

extension Figma.DropShadowEffect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropShadow = "DROP_SHADOW"
    }
}

extension Figma.DropShadowEffect {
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

extension Figma.DropShadowEffect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var radius: Figma.VariableAlias?
        public var spread: Figma.VariableAlias?
        public var color: Figma.VariableAlias?
        @Named("offsetX")
        public var offsetX: Figma.VariableAlias?
        @Named("offsetY")
        public var offsetY: Figma.VariableAlias?

        public init(
            radius: Figma.VariableAlias? = nil,
            spread: Figma.VariableAlias? = nil,
            color: Figma.VariableAlias? = nil,
            offsetX: Figma.VariableAlias? = nil,
            offsetY: Figma.VariableAlias? = nil
        ) {
            self.radius = radius
            self.spread = spread
            self.color = color
            self.offsetX = offsetX
            self.offsetY = offsetY
        }
    }
}
