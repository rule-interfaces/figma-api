import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShapeWithTextNode: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("shapeType")
        public var shapeType: Figma.ShapeWithTextNode.ShapeType
        public var id: String
        public var name: String
        @Named("scrollBehavior")
        public var scrollBehavior: Figma.ShapeWithTextNode.ScrollBehavior
        @Named("blendMode")
        public var blendMode: Figma.ShapeWithTextNode.BlendMode
        public var fills: [Figma.Paint]
        public var effects: [Figma.Effect]
        public var characters: String
        public var visible: Bool?
        public var locked: Bool?
        @Named("isFixed")
        public var isFixed: Bool?
        public var rotation: Double?
        @Named("componentPropertyReferences")
        public var componentPropertyReferences: [String: String]?
        @Named("pluginData")
        public var pluginData: JSON?
        @Named("sharedPluginData")
        public var sharedPluginData: JSON?
        @Named("boundVariables")
        public var boundVariables: Figma.ShapeWithTextNode.BoundVariables?
        @Named("explicitVariableModes")
        public var explicitVariableModes: [String: String]?
        @Named("absoluteBoundingBox")
        public var absoluteBoundingBox: Figma.Rectangle?
        @Named("absoluteRenderBounds")
        public var absoluteRenderBounds: Figma.Rectangle?
        @Named("preserveRatio")
        public var preserveRatio: Bool?
        public var constraints: Figma.LayoutConstraint?
        @Named("relativeTransform")
        public var relativeTransform: [[Double]]?
        public var size: Figma.Vector?
        @Named("layoutAlign")
        public var layoutAlign: Figma.ShapeWithTextNode.LayoutAlign?
        @Named("layoutGrow")
        public var layoutGrow: Double?
        @Named("layoutPositioning")
        public var layoutPositioning: Figma.ShapeWithTextNode.LayoutPositioning?
        @Named("minWidth")
        public var minWidth: Double?
        @Named("maxWidth")
        public var maxWidth: Double?
        @Named("minHeight")
        public var minHeight: Double?
        @Named("maxHeight")
        public var maxHeight: Double?
        @Named("layoutSizingHorizontal")
        public var layoutSizingHorizontal: Figma.ShapeWithTextNode.LayoutSizingHorizontal?
        @Named("layoutSizingVertical")
        public var layoutSizingVertical: Figma.ShapeWithTextNode.LayoutSizingVertical?
        @Named("gridRowCount")
        public var gridRowCount: Double?
        @Named("gridColumnCount")
        public var gridColumnCount: Double?
        @Named("gridRowGap")
        public var gridRowGap: Double?
        @Named("gridColumnGap")
        public var gridColumnGap: Double?
        @Named("gridColumnsSizing")
        public var gridColumnsSizing: String?
        @Named("gridRowsSizing")
        public var gridRowsSizing: String?
        @Named("gridChildHorizontalAlign")
        public var gridChildHorizontalAlign: Figma.ShapeWithTextNode.GridChildHorizontalAlign?
        @Named("gridChildVerticalAlign")
        public var gridChildVerticalAlign: Figma.ShapeWithTextNode.GridChildVerticalAlign?
        @Named("gridRowSpan")
        public var gridRowSpan: Double?
        @Named("gridColumnSpan")
        public var gridColumnSpan: Double?
        @Named("gridRowAnchorIndex")
        public var gridRowAnchorIndex: Double?
        @Named("gridColumnAnchorIndex")
        public var gridColumnAnchorIndex: Double?
        public var opacity: Double?
        public var styles: [String: String]?
        @Named("isMask")
        public var isMask: Bool?
        @Named("maskType")
        public var maskType: Figma.ShapeWithTextNode.MaskType?
        @Named("isMaskOutline")
        public var isMaskOutline: Bool?
        @Named("exportSettings")
        public var exportSettings: [Figma.ExportSetting]?
        @Named("cornerRadius")
        public var cornerRadius: Double?
        @Named("cornerSmoothing")
        public var cornerSmoothing: Double?
        @Named("rectangleCornerRadii")
        public var rectangleCornerRadii: [Double]?
        public var strokes: [Figma.Paint]?
        @Named("strokeWeight")
        public var strokeWeight: Double?
        @Named("strokeAlign")
        public var strokeAlign: Figma.ShapeWithTextNode.StrokeAlign?
        @Named("strokeJoin")
        public var strokeJoin: Figma.ShapeWithTextNode.StrokeJoin?
        @Named("strokeDashes")
        public var strokeDashes: [Double]?

        @inline(never)
        public init(
            type: String,
            shapeType: Figma.ShapeWithTextNode.ShapeType,
            id: String,
            name: String,
            scrollBehavior: Figma.ShapeWithTextNode.ScrollBehavior,
            blendMode: Figma.ShapeWithTextNode.BlendMode,
            fills: [Figma.Paint],
            effects: [Figma.Effect],
            characters: String,
            visible: Bool? = nil,
            locked: Bool? = nil,
            isFixed: Bool? = nil,
            rotation: Double? = nil,
            componentPropertyReferences: [String: String]? = nil,
            pluginData: JSON? = nil,
            sharedPluginData: JSON? = nil,
            boundVariables: Figma.ShapeWithTextNode.BoundVariables? = nil,
            explicitVariableModes: [String: String]? = nil,
            absoluteBoundingBox: Figma.Rectangle? = nil,
            absoluteRenderBounds: Figma.Rectangle? = nil,
            preserveRatio: Bool? = nil,
            constraints: Figma.LayoutConstraint? = nil,
            relativeTransform: [[Double]]? = nil,
            size: Figma.Vector? = nil,
            layoutAlign: Figma.ShapeWithTextNode.LayoutAlign? = nil,
            layoutGrow: Double? = nil,
            layoutPositioning: Figma.ShapeWithTextNode.LayoutPositioning? = nil,
            minWidth: Double? = nil,
            maxWidth: Double? = nil,
            minHeight: Double? = nil,
            maxHeight: Double? = nil,
            layoutSizingHorizontal: Figma.ShapeWithTextNode.LayoutSizingHorizontal? = nil,
            layoutSizingVertical: Figma.ShapeWithTextNode.LayoutSizingVertical? = nil,
            gridRowCount: Double? = nil,
            gridColumnCount: Double? = nil,
            gridRowGap: Double? = nil,
            gridColumnGap: Double? = nil,
            gridColumnsSizing: String? = nil,
            gridRowsSizing: String? = nil,
            gridChildHorizontalAlign: Figma.ShapeWithTextNode.GridChildHorizontalAlign? = nil,
            gridChildVerticalAlign: Figma.ShapeWithTextNode.GridChildVerticalAlign? = nil,
            gridRowSpan: Double? = nil,
            gridColumnSpan: Double? = nil,
            gridRowAnchorIndex: Double? = nil,
            gridColumnAnchorIndex: Double? = nil,
            opacity: Double? = nil,
            styles: [String: String]? = nil,
            isMask: Bool? = nil,
            maskType: Figma.ShapeWithTextNode.MaskType? = nil,
            isMaskOutline: Bool? = nil,
            exportSettings: [Figma.ExportSetting]? = nil,
            cornerRadius: Double? = nil,
            cornerSmoothing: Double? = nil,
            rectangleCornerRadii: [Double]? = nil,
            strokes: [Figma.Paint]? = nil,
            strokeWeight: Double? = nil,
            strokeAlign: Figma.ShapeWithTextNode.StrokeAlign? = nil,
            strokeJoin: Figma.ShapeWithTextNode.StrokeJoin? = nil,
            strokeDashes: [Double]? = nil
        ) {
            self.type = type
            self.shapeType = shapeType
            self.id = id
            self.name = name
            self.scrollBehavior = scrollBehavior
            self.blendMode = blendMode
            self.fills = fills
            self.effects = effects
            self.characters = characters
            self.visible = visible
            self.locked = locked
            self.isFixed = isFixed
            self.rotation = rotation
            self.componentPropertyReferences = componentPropertyReferences
            self.pluginData = pluginData
            self.sharedPluginData = sharedPluginData
            self.boundVariables = boundVariables
            self.explicitVariableModes = explicitVariableModes
            self.absoluteBoundingBox = absoluteBoundingBox
            self.absoluteRenderBounds = absoluteRenderBounds
            self.preserveRatio = preserveRatio
            self.constraints = constraints
            self.relativeTransform = relativeTransform
            self.size = size
            self.layoutAlign = layoutAlign
            self.layoutGrow = layoutGrow
            self.layoutPositioning = layoutPositioning
            self.minWidth = minWidth
            self.maxWidth = maxWidth
            self.minHeight = minHeight
            self.maxHeight = maxHeight
            self.layoutSizingHorizontal = layoutSizingHorizontal
            self.layoutSizingVertical = layoutSizingVertical
            self.gridRowCount = gridRowCount
            self.gridColumnCount = gridColumnCount
            self.gridRowGap = gridRowGap
            self.gridColumnGap = gridColumnGap
            self.gridColumnsSizing = gridColumnsSizing
            self.gridRowsSizing = gridRowsSizing
            self.gridChildHorizontalAlign = gridChildHorizontalAlign
            self.gridChildVerticalAlign = gridChildVerticalAlign
            self.gridRowSpan = gridRowSpan
            self.gridColumnSpan = gridColumnSpan
            self.gridRowAnchorIndex = gridRowAnchorIndex
            self.gridColumnAnchorIndex = gridColumnAnchorIndex
            self.opacity = opacity
            self.styles = styles
            self.isMask = isMask
            self.maskType = maskType
            self.isMaskOutline = isMaskOutline
            self.exportSettings = exportSettings
            self.cornerRadius = cornerRadius
            self.cornerSmoothing = cornerSmoothing
            self.rectangleCornerRadii = rectangleCornerRadii
            self.strokes = strokes
            self.strokeWeight = strokeWeight
            self.strokeAlign = strokeAlign
            self.strokeJoin = strokeJoin
            self.strokeDashes = strokeDashes
        }
    }
}

extension Figma.ShapeWithTextNode.ShapeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARE": .square
            case "ELLIPSE": .ellipse
            case "ROUNDED_RECTANGLE": .roundedRectangle
            case "DIAMOND": .diamond
            case "TRIANGLE_UP": .triangleUp
            case "TRIANGLE_DOWN": .triangleDown
            case "PARALLELOGRAM_RIGHT": .parallelogramRight
            case "PARALLELOGRAM_LEFT": .parallelogramLeft
            case "ENG_DATABASE": .engDatabase
            case "ENG_QUEUE": .engQueue
            case "ENG_FILE": .engFile
            case "ENG_FOLDER": .engFolder
            case "TRAPEZOID": .trapezoid
            case "PREDEFINED_PROCESS": .predefinedProcess
            case "SHIELD": .shield
            case "DOCUMENT_SINGLE": .documentSingle
            case "DOCUMENT_MULTIPLE": .documentMultiple
            case "MANUAL_INPUT": .manualInput
            case "HEXAGON": .hexagon
            case "CHEVRON": .chevron
            case "PENTAGON": .pentagon
            case "OCTAGON": .octagon
            case "STAR": .star
            case "PLUS": .plus
            case "ARROW_LEFT": .arrowLeft
            case "ARROW_RIGHT": .arrowRight
            case "SUMMING_JUNCTION": .summingJunction
            case "OR": .or
            case "SPEECH_BUBBLE": .speechBubble
            case "INTERNAL_STORAGE": .internalStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .square: "SQUARE"
        case .ellipse: "ELLIPSE"
        case .roundedRectangle: "ROUNDED_RECTANGLE"
        case .diamond: "DIAMOND"
        case .triangleUp: "TRIANGLE_UP"
        case .triangleDown: "TRIANGLE_DOWN"
        case .parallelogramRight: "PARALLELOGRAM_RIGHT"
        case .parallelogramLeft: "PARALLELOGRAM_LEFT"
        case .engDatabase: "ENG_DATABASE"
        case .engQueue: "ENG_QUEUE"
        case .engFile: "ENG_FILE"
        case .engFolder: "ENG_FOLDER"
        case .trapezoid: "TRAPEZOID"
        case .predefinedProcess: "PREDEFINED_PROCESS"
        case .shield: "SHIELD"
        case .documentSingle: "DOCUMENT_SINGLE"
        case .documentMultiple: "DOCUMENT_MULTIPLE"
        case .manualInput: "MANUAL_INPUT"
        case .hexagon: "HEXAGON"
        case .chevron: "CHEVRON"
        case .pentagon: "PENTAGON"
        case .octagon: "OCTAGON"
        case .star: "STAR"
        case .plus: "PLUS"
        case .arrowLeft: "ARROW_LEFT"
        case .arrowRight: "ARROW_RIGHT"
        case .summingJunction: "SUMMING_JUNCTION"
        case .or: "OR"
        case .speechBubble: "SPEECH_BUBBLE"
        case .internalStorage: "INTERNAL_STORAGE"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.ScrollBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCROLLS": .scrolls
            case "FIXED": .fixed
            case "STICKY_SCROLLS": .stickyScrolls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scrolls: "SCROLLS"
        case .fixed: "FIXED"
        case .stickyScrolls: "STICKY_SCROLLS"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.BoundVariables {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        public var x: Figma.VariableAlias?
        public var y: Figma.VariableAlias?

        public init(x: Figma.VariableAlias? = nil, y: Figma.VariableAlias? = nil) {
            self.x = x
            self.y = y
        }
    }
}

extension Figma.ShapeWithTextNode.BoundVariables {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndividualStrokeWeights: Hashable, Sendable, JSON.Coded {
        public var top: Figma.VariableAlias?
        public var bottom: Figma.VariableAlias?
        public var left: Figma.VariableAlias?
        public var right: Figma.VariableAlias?

        public init(top: Figma.VariableAlias? = nil, bottom: Figma.VariableAlias? = nil, left: Figma.VariableAlias? = nil, right: Figma.VariableAlias? = nil) {
            self.top = top
            self.bottom = bottom
            self.left = left
            self.right = right
        }
    }
}

extension Figma.ShapeWithTextNode.BoundVariables {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RectangleCornerRadii: Hashable, Sendable, JSON.Coded {
        @Named("RECTANGLE_TOP_LEFT_CORNER_RADIUS")
        public var rectangleTopLeftCornerRadius: Figma.VariableAlias?
        @Named("RECTANGLE_TOP_RIGHT_CORNER_RADIUS")
        public var rectangleTopRightCornerRadius: Figma.VariableAlias?
        @Named("RECTANGLE_BOTTOM_LEFT_CORNER_RADIUS")
        public var rectangleBottomLeftCornerRadius: Figma.VariableAlias?
        @Named("RECTANGLE_BOTTOM_RIGHT_CORNER_RADIUS")
        public var rectangleBottomRightCornerRadius: Figma.VariableAlias?

        public init(
            rectangleTopLeftCornerRadius: Figma.VariableAlias? = nil,
            rectangleTopRightCornerRadius: Figma.VariableAlias? = nil,
            rectangleBottomLeftCornerRadius: Figma.VariableAlias? = nil,
            rectangleBottomRightCornerRadius: Figma.VariableAlias? = nil
        ) {
            self.rectangleTopLeftCornerRadius = rectangleTopLeftCornerRadius
            self.rectangleTopRightCornerRadius = rectangleTopRightCornerRadius
            self.rectangleBottomLeftCornerRadius = rectangleBottomLeftCornerRadius
            self.rectangleBottomRightCornerRadius = rectangleBottomRightCornerRadius
        }
    }
}

extension Figma.ShapeWithTextNode.LayoutAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INHERIT": .inherit
            case "STRETCH": .stretch
            case "MIN": .min
            case "CENTER": .center
            case "MAX": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inherit: "INHERIT"
        case .stretch: "STRETCH"
        case .min: "MIN"
        case .center: "CENTER"
        case .max: "MAX"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.LayoutPositioning {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "ABSOLUTE": .absolute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .absolute: "ABSOLUTE"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.LayoutSizingHorizontal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "HUG": .hug
            case "FILL": .fill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .hug: "HUG"
        case .fill: "FILL"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.LayoutSizingVertical {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "HUG": .hug
            case "FILL": .fill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .hug: "HUG"
        case .fill: "FILL"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.GridChildHorizontalAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MIN": .min
            case "CENTER": .center
            case "MAX": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .min: "MIN"
        case .center: "CENTER"
        case .max: "MAX"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.GridChildVerticalAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MIN": .min
            case "CENTER": .center
            case "MAX": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .min: "MIN"
        case .center: "CENTER"
        case .max: "MAX"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.BlendMode {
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

extension Figma.ShapeWithTextNode.MaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALPHA": .alpha
            case "VECTOR": .vector
            case "LUMINANCE": .luminance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alpha: "ALPHA"
        case .vector: "VECTOR"
        case .luminance: "LUMINANCE"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.StrokeAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSIDE": .inside
            case "OUTSIDE": .outside
            case "CENTER": .center
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inside: "INSIDE"
        case .outside: "OUTSIDE"
        case .center: "CENTER"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode.StrokeJoin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MITER": .miter
            case "BEVEL": .bevel
            case "ROUND": .round
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .miter: "MITER"
        case .bevel: "BEVEL"
        case .round: "ROUND"
        case .other(let value): value
        }
    }
}

extension Figma.ShapeWithTextNode {
    public enum ShapeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case square
        case ellipse
        case roundedRectangle
        case diamond
        case triangleUp
        case triangleDown
        case parallelogramRight
        case parallelogramLeft
        case engDatabase
        case engQueue
        case engFile
        case engFolder
        case trapezoid
        case predefinedProcess
        case shield
        case documentSingle
        case documentMultiple
        case manualInput
        case hexagon
        case chevron
        case pentagon
        case octagon
        case star
        case plus
        case arrowLeft
        case arrowRight
        case summingJunction
        case or
        case speechBubble
        case internalStorage
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum ScrollBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrolls
        case fixed
        case stickyScrolls
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var size: Figma.ShapeWithTextNode.BoundVariables.Size?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.ShapeWithTextNode.BoundVariables.IndividualStrokeWeights?
        public var characters: Figma.VariableAlias?
        @Named("itemSpacing")
        public var itemSpacing: Figma.VariableAlias?
        @Named("paddingLeft")
        public var paddingLeft: Figma.VariableAlias?
        @Named("paddingRight")
        public var paddingRight: Figma.VariableAlias?
        @Named("paddingTop")
        public var paddingTop: Figma.VariableAlias?
        @Named("paddingBottom")
        public var paddingBottom: Figma.VariableAlias?
        public var visible: Figma.VariableAlias?
        @Named("topLeftRadius")
        public var topLeftRadius: Figma.VariableAlias?
        @Named("topRightRadius")
        public var topRightRadius: Figma.VariableAlias?
        @Named("bottomLeftRadius")
        public var bottomLeftRadius: Figma.VariableAlias?
        @Named("bottomRightRadius")
        public var bottomRightRadius: Figma.VariableAlias?
        @Named("minWidth")
        public var minWidth: Figma.VariableAlias?
        @Named("maxWidth")
        public var maxWidth: Figma.VariableAlias?
        @Named("minHeight")
        public var minHeight: Figma.VariableAlias?
        @Named("maxHeight")
        public var maxHeight: Figma.VariableAlias?
        @Named("counterAxisSpacing")
        public var counterAxisSpacing: Figma.VariableAlias?
        public var opacity: Figma.VariableAlias?
        @Named("fontFamily")
        public var fontFamily: [Figma.VariableAlias]?
        @Named("fontSize")
        public var fontSize: [Figma.VariableAlias]?
        @Named("fontStyle")
        public var fontStyle: [Figma.VariableAlias]?
        @Named("fontWeight")
        public var fontWeight: [Figma.VariableAlias]?
        @Named("letterSpacing")
        public var letterSpacing: [Figma.VariableAlias]?
        @Named("lineHeight")
        public var lineHeight: [Figma.VariableAlias]?
        @Named("paragraphSpacing")
        public var paragraphSpacing: [Figma.VariableAlias]?
        @Named("paragraphIndent")
        public var paragraphIndent: [Figma.VariableAlias]?
        public var fills: [Figma.VariableAlias]?
        public var strokes: [Figma.VariableAlias]?
        @Named("componentProperties")
        public var componentProperties: [String: Figma.VariableAlias]?
        @Named("textRangeFills")
        public var textRangeFills: [Figma.VariableAlias]?
        public var effects: [Figma.VariableAlias]?
        @Named("layoutGrids")
        public var layoutGrids: [Figma.VariableAlias]?
        @Named("rectangleCornerRadii")
        public var rectangleCornerRadii: Figma.ShapeWithTextNode.BoundVariables.RectangleCornerRadii?

        @inline(never)
        public init(
            size: Figma.ShapeWithTextNode.BoundVariables.Size? = nil,
            individualStrokeWeights: Figma.ShapeWithTextNode.BoundVariables.IndividualStrokeWeights? = nil,
            characters: Figma.VariableAlias? = nil,
            itemSpacing: Figma.VariableAlias? = nil,
            paddingLeft: Figma.VariableAlias? = nil,
            paddingRight: Figma.VariableAlias? = nil,
            paddingTop: Figma.VariableAlias? = nil,
            paddingBottom: Figma.VariableAlias? = nil,
            visible: Figma.VariableAlias? = nil,
            topLeftRadius: Figma.VariableAlias? = nil,
            topRightRadius: Figma.VariableAlias? = nil,
            bottomLeftRadius: Figma.VariableAlias? = nil,
            bottomRightRadius: Figma.VariableAlias? = nil,
            minWidth: Figma.VariableAlias? = nil,
            maxWidth: Figma.VariableAlias? = nil,
            minHeight: Figma.VariableAlias? = nil,
            maxHeight: Figma.VariableAlias? = nil,
            counterAxisSpacing: Figma.VariableAlias? = nil,
            opacity: Figma.VariableAlias? = nil,
            fontFamily: [Figma.VariableAlias]? = nil,
            fontSize: [Figma.VariableAlias]? = nil,
            fontStyle: [Figma.VariableAlias]? = nil,
            fontWeight: [Figma.VariableAlias]? = nil,
            letterSpacing: [Figma.VariableAlias]? = nil,
            lineHeight: [Figma.VariableAlias]? = nil,
            paragraphSpacing: [Figma.VariableAlias]? = nil,
            paragraphIndent: [Figma.VariableAlias]? = nil,
            fills: [Figma.VariableAlias]? = nil,
            strokes: [Figma.VariableAlias]? = nil,
            componentProperties: [String: Figma.VariableAlias]? = nil,
            textRangeFills: [Figma.VariableAlias]? = nil,
            effects: [Figma.VariableAlias]? = nil,
            layoutGrids: [Figma.VariableAlias]? = nil,
            rectangleCornerRadii: Figma.ShapeWithTextNode.BoundVariables.RectangleCornerRadii? = nil
        ) {
            self.size = size
            self.individualStrokeWeights = individualStrokeWeights
            self.characters = characters
            self.itemSpacing = itemSpacing
            self.paddingLeft = paddingLeft
            self.paddingRight = paddingRight
            self.paddingTop = paddingTop
            self.paddingBottom = paddingBottom
            self.visible = visible
            self.topLeftRadius = topLeftRadius
            self.topRightRadius = topRightRadius
            self.bottomLeftRadius = bottomLeftRadius
            self.bottomRightRadius = bottomRightRadius
            self.minWidth = minWidth
            self.maxWidth = maxWidth
            self.minHeight = minHeight
            self.maxHeight = maxHeight
            self.counterAxisSpacing = counterAxisSpacing
            self.opacity = opacity
            self.fontFamily = fontFamily
            self.fontSize = fontSize
            self.fontStyle = fontStyle
            self.fontWeight = fontWeight
            self.letterSpacing = letterSpacing
            self.lineHeight = lineHeight
            self.paragraphSpacing = paragraphSpacing
            self.paragraphIndent = paragraphIndent
            self.fills = fills
            self.strokes = strokes
            self.componentProperties = componentProperties
            self.textRangeFills = textRangeFills
            self.effects = effects
            self.layoutGrids = layoutGrids
            self.rectangleCornerRadii = rectangleCornerRadii
        }
    }
}

extension Figma.ShapeWithTextNode {
    public enum LayoutAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case stretch
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum LayoutPositioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case absolute
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum LayoutSizingHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum LayoutSizingVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum GridChildHorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum GridChildVerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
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

extension Figma.ShapeWithTextNode {
    public enum MaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alpha
        case vector
        case luminance
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum StrokeAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inside
        case outside
        case center
        case other(String)
    }
}

extension Figma.ShapeWithTextNode {
    public enum StrokeJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miter
        case bevel
        case round
        case other(String)
    }
}
