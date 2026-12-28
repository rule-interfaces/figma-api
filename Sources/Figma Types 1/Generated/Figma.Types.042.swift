import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorNode: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("connectorStart")
        public var connectorStart: Figma.ConnectorEndpoint
        @Named("connectorEnd")
        public var connectorEnd: Figma.ConnectorEndpoint
        @Named("connectorStartStrokeCap")
        public var connectorStartStrokeCap: Figma.ConnectorNode.ConnectorStartStrokeCap
        @Named("connectorEndStrokeCap")
        public var connectorEndStrokeCap: Figma.ConnectorNode.ConnectorEndStrokeCap
        @Named("connectorLineType")
        public var connectorLineType: Figma.ConnectorNode.ConnectorLineType
        public var id: String
        public var name: String
        @Named("scrollBehavior")
        public var scrollBehavior: Figma.ConnectorNode.ScrollBehavior
        @Named("blendMode")
        public var blendMode: Figma.ConnectorNode.BlendMode
        public var effects: [Figma.Effect]
        public var characters: String
        @Named("textBackground")
        public var textBackground: Figma.ConnectorTextBackground?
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
        public var boundVariables: Figma.ConnectorNode.BoundVariables?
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
        public var layoutAlign: Figma.ConnectorNode.LayoutAlign?
        @Named("layoutGrow")
        public var layoutGrow: Double?
        @Named("layoutPositioning")
        public var layoutPositioning: Figma.ConnectorNode.LayoutPositioning?
        @Named("minWidth")
        public var minWidth: Double?
        @Named("maxWidth")
        public var maxWidth: Double?
        @Named("minHeight")
        public var minHeight: Double?
        @Named("maxHeight")
        public var maxHeight: Double?
        @Named("layoutSizingHorizontal")
        public var layoutSizingHorizontal: Figma.ConnectorNode.LayoutSizingHorizontal?
        @Named("layoutSizingVertical")
        public var layoutSizingVertical: Figma.ConnectorNode.LayoutSizingVertical?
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
        public var gridChildHorizontalAlign: Figma.ConnectorNode.GridChildHorizontalAlign?
        @Named("gridChildVerticalAlign")
        public var gridChildVerticalAlign: Figma.ConnectorNode.GridChildVerticalAlign?
        @Named("gridRowSpan")
        public var gridRowSpan: Double?
        @Named("gridColumnSpan")
        public var gridColumnSpan: Double?
        @Named("gridRowAnchorIndex")
        public var gridRowAnchorIndex: Double?
        @Named("gridColumnAnchorIndex")
        public var gridColumnAnchorIndex: Double?
        public var opacity: Double?
        @Named("exportSettings")
        public var exportSettings: [Figma.ExportSetting]?
        public var strokes: [Figma.Paint]?
        @Named("strokeWeight")
        public var strokeWeight: Double?
        @Named("strokeAlign")
        public var strokeAlign: Figma.ConnectorNode.StrokeAlign?
        @Named("strokeJoin")
        public var strokeJoin: Figma.ConnectorNode.StrokeJoin?
        @Named("strokeDashes")
        public var strokeDashes: [Double]?

        @inline(never)
        public init(
            type: String,
            connectorStart: Figma.ConnectorEndpoint,
            connectorEnd: Figma.ConnectorEndpoint,
            connectorStartStrokeCap: Figma.ConnectorNode.ConnectorStartStrokeCap,
            connectorEndStrokeCap: Figma.ConnectorNode.ConnectorEndStrokeCap,
            connectorLineType: Figma.ConnectorNode.ConnectorLineType,
            id: String,
            name: String,
            scrollBehavior: Figma.ConnectorNode.ScrollBehavior,
            blendMode: Figma.ConnectorNode.BlendMode,
            effects: [Figma.Effect],
            characters: String,
            textBackground: Figma.ConnectorTextBackground? = nil,
            visible: Bool? = nil,
            locked: Bool? = nil,
            isFixed: Bool? = nil,
            rotation: Double? = nil,
            componentPropertyReferences: [String: String]? = nil,
            pluginData: JSON? = nil,
            sharedPluginData: JSON? = nil,
            boundVariables: Figma.ConnectorNode.BoundVariables? = nil,
            explicitVariableModes: [String: String]? = nil,
            absoluteBoundingBox: Figma.Rectangle? = nil,
            absoluteRenderBounds: Figma.Rectangle? = nil,
            preserveRatio: Bool? = nil,
            constraints: Figma.LayoutConstraint? = nil,
            relativeTransform: [[Double]]? = nil,
            size: Figma.Vector? = nil,
            layoutAlign: Figma.ConnectorNode.LayoutAlign? = nil,
            layoutGrow: Double? = nil,
            layoutPositioning: Figma.ConnectorNode.LayoutPositioning? = nil,
            minWidth: Double? = nil,
            maxWidth: Double? = nil,
            minHeight: Double? = nil,
            maxHeight: Double? = nil,
            layoutSizingHorizontal: Figma.ConnectorNode.LayoutSizingHorizontal? = nil,
            layoutSizingVertical: Figma.ConnectorNode.LayoutSizingVertical? = nil,
            gridRowCount: Double? = nil,
            gridColumnCount: Double? = nil,
            gridRowGap: Double? = nil,
            gridColumnGap: Double? = nil,
            gridColumnsSizing: String? = nil,
            gridRowsSizing: String? = nil,
            gridChildHorizontalAlign: Figma.ConnectorNode.GridChildHorizontalAlign? = nil,
            gridChildVerticalAlign: Figma.ConnectorNode.GridChildVerticalAlign? = nil,
            gridRowSpan: Double? = nil,
            gridColumnSpan: Double? = nil,
            gridRowAnchorIndex: Double? = nil,
            gridColumnAnchorIndex: Double? = nil,
            opacity: Double? = nil,
            exportSettings: [Figma.ExportSetting]? = nil,
            strokes: [Figma.Paint]? = nil,
            strokeWeight: Double? = nil,
            strokeAlign: Figma.ConnectorNode.StrokeAlign? = nil,
            strokeJoin: Figma.ConnectorNode.StrokeJoin? = nil,
            strokeDashes: [Double]? = nil
        ) {
            self.type = type
            self.connectorStart = connectorStart
            self.connectorEnd = connectorEnd
            self.connectorStartStrokeCap = connectorStartStrokeCap
            self.connectorEndStrokeCap = connectorEndStrokeCap
            self.connectorLineType = connectorLineType
            self.id = id
            self.name = name
            self.scrollBehavior = scrollBehavior
            self.blendMode = blendMode
            self.effects = effects
            self.characters = characters
            self.textBackground = textBackground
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
            self.exportSettings = exportSettings
            self.strokes = strokes
            self.strokeWeight = strokeWeight
            self.strokeAlign = strokeAlign
            self.strokeJoin = strokeJoin
            self.strokeDashes = strokeDashes
        }
    }
}

extension Figma.ConnectorNode.ConnectorStartStrokeCap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LINE_ARROW": .lineArrow
            case "TRIANGLE_ARROW": .triangleArrow
            case "DIAMOND_FILLED": .diamondFilled
            case "CIRCLE_FILLED": .circleFilled
            case "TRIANGLE_FILLED": .triangleFilled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .lineArrow: "LINE_ARROW"
        case .triangleArrow: "TRIANGLE_ARROW"
        case .diamondFilled: "DIAMOND_FILLED"
        case .circleFilled: "CIRCLE_FILLED"
        case .triangleFilled: "TRIANGLE_FILLED"
        case .other(let value): value
        }
    }
}

extension Figma.ConnectorNode.ConnectorEndStrokeCap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LINE_ARROW": .lineArrow
            case "TRIANGLE_ARROW": .triangleArrow
            case "DIAMOND_FILLED": .diamondFilled
            case "CIRCLE_FILLED": .circleFilled
            case "TRIANGLE_FILLED": .triangleFilled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .lineArrow: "LINE_ARROW"
        case .triangleArrow: "TRIANGLE_ARROW"
        case .diamondFilled: "DIAMOND_FILLED"
        case .circleFilled: "CIRCLE_FILLED"
        case .triangleFilled: "TRIANGLE_FILLED"
        case .other(let value): value
        }
    }
}

extension Figma.ConnectorNode.ConnectorLineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRAIGHT": .straight
            case "ELBOWED": .elbowed
            case "CURVED": .curved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .straight: "STRAIGHT"
        case .elbowed: "ELBOWED"
        case .curved: "CURVED"
        case .other(let value): value
        }
    }
}

extension Figma.ConnectorNode.ScrollBehavior {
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

extension Figma.ConnectorNode.BoundVariables {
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

extension Figma.ConnectorNode.BoundVariables {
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

extension Figma.ConnectorNode.BoundVariables {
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

extension Figma.ConnectorNode.LayoutAlign {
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

extension Figma.ConnectorNode.LayoutPositioning {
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

extension Figma.ConnectorNode.LayoutSizingHorizontal {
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

extension Figma.ConnectorNode.LayoutSizingVertical {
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

extension Figma.ConnectorNode.GridChildHorizontalAlign {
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

extension Figma.ConnectorNode.GridChildVerticalAlign {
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

extension Figma.ConnectorNode.BlendMode {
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

extension Figma.ConnectorNode.StrokeAlign {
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

extension Figma.ConnectorNode.StrokeJoin {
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

extension Figma.ConnectorNode {
    public enum ConnectorStartStrokeCap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lineArrow
        case triangleArrow
        case diamondFilled
        case circleFilled
        case triangleFilled
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum ConnectorEndStrokeCap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lineArrow
        case triangleArrow
        case diamondFilled
        case circleFilled
        case triangleFilled
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum ConnectorLineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case straight
        case elbowed
        case curved
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum ScrollBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrolls
        case fixed
        case stickyScrolls
        case other(String)
    }
}

extension Figma.ConnectorNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var size: Figma.ConnectorNode.BoundVariables.Size?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.ConnectorNode.BoundVariables.IndividualStrokeWeights?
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
        public var rectangleCornerRadii: Figma.ConnectorNode.BoundVariables.RectangleCornerRadii?

        @inline(never)
        public init(
            size: Figma.ConnectorNode.BoundVariables.Size? = nil,
            individualStrokeWeights: Figma.ConnectorNode.BoundVariables.IndividualStrokeWeights? = nil,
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
            rectangleCornerRadii: Figma.ConnectorNode.BoundVariables.RectangleCornerRadii? = nil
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

extension Figma.ConnectorNode {
    public enum LayoutAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case stretch
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum LayoutPositioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case absolute
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum LayoutSizingHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum LayoutSizingVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum GridChildHorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum GridChildVerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.ConnectorNode {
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

extension Figma.ConnectorNode {
    public enum StrokeAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inside
        case outside
        case center
        case other(String)
    }
}

extension Figma.ConnectorNode {
    public enum StrokeJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miter
        case bevel
        case round
        case other(String)
    }
}
