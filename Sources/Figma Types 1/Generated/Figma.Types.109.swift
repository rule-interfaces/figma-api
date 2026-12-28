import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagePaint: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ImagePaint.TypeValue
        @Named("scaleMode")
        public var scaleMode: Figma.ImagePaint.ScaleMode
        @Named("imageRef")
        public var imageRef: String
        @Named("blendMode")
        public var blendMode: Figma.ImagePaint.BlendMode
        @Named("imageTransform")
        public var imageTransform: [[Double]]?
        @Named("scalingFactor")
        public var scalingFactor: Double?
        public var filters: Figma.ImageFilters?
        public var rotation: Double?
        @Named("gifRef")
        public var gifRef: String?
        public var visible: Bool?
        public var opacity: Double?

        public init(
            scaleMode: Figma.ImagePaint.ScaleMode,
            imageRef: String,
            blendMode: Figma.ImagePaint.BlendMode,
            imageTransform: [[Double]]? = nil,
            scalingFactor: Double? = nil,
            filters: Figma.ImageFilters? = nil,
            rotation: Double? = nil,
            gifRef: String? = nil,
            visible: Bool? = nil,
            opacity: Double? = nil
        ) {
            self.scaleMode = scaleMode
            self.imageRef = imageRef
            self.blendMode = blendMode
            self.imageTransform = imageTransform
            self.scalingFactor = scalingFactor
            self.filters = filters
            self.rotation = rotation
            self.gifRef = gifRef
            self.visible = visible
            self.opacity = opacity
            self.type = .image
        }

        private init(
            type: Figma.ImagePaint.TypeValue,
            scaleMode: Figma.ImagePaint.ScaleMode,
            imageRef: String,
            blendMode: Figma.ImagePaint.BlendMode,
            imageTransform: [[Double]]?,
            scalingFactor: Double?,
            filters: Figma.ImageFilters?,
            rotation: Double?,
            gifRef: String?,
            visible: Bool?,
            opacity: Double?
        ) {
            self.type = type
            self.scaleMode = scaleMode
            self.imageRef = imageRef
            self.blendMode = blendMode
            self.imageTransform = imageTransform
            self.scalingFactor = scalingFactor
            self.filters = filters
            self.rotation = rotation
            self.gifRef = gifRef
            self.visible = visible
            self.opacity = opacity
        }
    }
}

extension Figma.ImagePaint.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ImagePaint.ScaleMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILL": .fill
            case "FIT": .fit
            case "TILE": .tile
            case "STRETCH": .stretch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "FILL"
        case .fit: "FIT"
        case .tile: "TILE"
        case .stretch: "STRETCH"
        case .other(let value): value
        }
    }
}

extension Figma.ImagePaint.BlendMode {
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

extension Figma.ImagePaint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image = "IMAGE"
    }
}

extension Figma.ImagePaint {
    public enum ScaleMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case fit
        case tile
        case stretch
        case other(String)
    }
}

extension Figma.ImagePaint {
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
