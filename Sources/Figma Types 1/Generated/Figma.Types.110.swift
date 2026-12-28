import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatternPaint: Hashable, Sendable, JSON.Coded {
        public let type: Figma.PatternPaint.TypeValue
        @Named("sourceNodeId")
        public var sourceNodeId: String
        @Named("tileType")
        public var tileType: Figma.PatternPaint.TileType
        @Named("scalingFactor")
        public var scalingFactor: Double
        public var spacing: Figma.Vector
        @Named("horizontalAlignment")
        public var horizontalAlignment: Figma.PatternPaint.HorizontalAlignment
        @Named("verticalAlignment")
        public var verticalAlignment: Figma.PatternPaint.VerticalAlignment
        @Named("blendMode")
        public var blendMode: Figma.PatternPaint.BlendMode
        public var visible: Bool?
        public var opacity: Double?

        public init(
            sourceNodeId: String,
            tileType: Figma.PatternPaint.TileType,
            scalingFactor: Double,
            spacing: Figma.Vector,
            horizontalAlignment: Figma.PatternPaint.HorizontalAlignment,
            verticalAlignment: Figma.PatternPaint.VerticalAlignment,
            blendMode: Figma.PatternPaint.BlendMode,
            visible: Bool? = nil,
            opacity: Double? = nil
        ) {
            self.sourceNodeId = sourceNodeId
            self.tileType = tileType
            self.scalingFactor = scalingFactor
            self.spacing = spacing
            self.horizontalAlignment = horizontalAlignment
            self.verticalAlignment = verticalAlignment
            self.blendMode = blendMode
            self.visible = visible
            self.opacity = opacity
            self.type = .pattern
        }

        private init(
            type: Figma.PatternPaint.TypeValue,
            sourceNodeId: String,
            tileType: Figma.PatternPaint.TileType,
            scalingFactor: Double,
            spacing: Figma.Vector,
            horizontalAlignment: Figma.PatternPaint.HorizontalAlignment,
            verticalAlignment: Figma.PatternPaint.VerticalAlignment,
            blendMode: Figma.PatternPaint.BlendMode,
            visible: Bool?,
            opacity: Double?
        ) {
            self.type = type
            self.sourceNodeId = sourceNodeId
            self.tileType = tileType
            self.scalingFactor = scalingFactor
            self.spacing = spacing
            self.horizontalAlignment = horizontalAlignment
            self.verticalAlignment = verticalAlignment
            self.blendMode = blendMode
            self.visible = visible
            self.opacity = opacity
        }
    }
}

extension Figma.PatternPaint.TypeValue {
    public var description: String { rawValue }
}

extension Figma.PatternPaint.TileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECTANGULAR": .rectangular
            case "HORIZONTAL_HEXAGONAL": .horizontalHexagonal
            case "VERTICAL_HEXAGONAL": .verticalHexagonal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rectangular: "RECTANGULAR"
        case .horizontalHexagonal: "HORIZONTAL_HEXAGONAL"
        case .verticalHexagonal: "VERTICAL_HEXAGONAL"
        case .other(let value): value
        }
    }
}

extension Figma.PatternPaint.HorizontalAlignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START": .start
            case "CENTER": .center
            case "END": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "START"
        case .center: "CENTER"
        case .end: "END"
        case .other(let value): value
        }
    }
}

extension Figma.PatternPaint.VerticalAlignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START": .start
            case "CENTER": .center
            case "END": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "START"
        case .center: "CENTER"
        case .end: "END"
        case .other(let value): value
        }
    }
}

extension Figma.PatternPaint.BlendMode {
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

extension Figma.PatternPaint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pattern = "PATTERN"
    }
}

extension Figma.PatternPaint {
    public enum TileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rectangular
        case horizontalHexagonal
        case verticalHexagonal
        case other(String)
    }
}

extension Figma.PatternPaint {
    public enum HorizontalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case center
        case end
        case other(String)
    }
}

extension Figma.PatternPaint {
    public enum VerticalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case center
        case end
        case other(String)
    }
}

extension Figma.PatternPaint {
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
