import Coder_Macros
public import Figma_Types_1
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SectionNode: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("sectionContentsHidden")
        public var sectionContentsHidden: Bool
        public var id: String
        public var name: String
        @Named("scrollBehavior")
        public var scrollBehavior: Figma.SectionNode.ScrollBehavior
        public var fills: [Figma.Paint]
        public var children: [Figma.SubcanvasNode]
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
        public var boundVariables: Figma.SectionNode.BoundVariables?
        @Named("explicitVariableModes")
        public var explicitVariableModes: [String: String]?
        public var styles: [String: String]?
        public var strokes: [Figma.Paint]?
        @Named("strokeWeight")
        public var strokeWeight: Double?
        @Named("strokeAlign")
        public var strokeAlign: Figma.SectionNode.StrokeAlign?
        @Named("strokeJoin")
        public var strokeJoin: Figma.SectionNode.StrokeJoin?
        @Named("strokeDashes")
        public var strokeDashes: [Double]?
        @Named("fillOverrideTable")
        public var fillOverrideTable: [String: Figma.PaintOverride?]?
        @Named("fillGeometry")
        public var fillGeometry: [Figma.PathValue]?
        @Named("strokeGeometry")
        public var strokeGeometry: [Figma.PathValue]?
        @Named("strokeCap")
        public var strokeCap: Figma.SectionNode.StrokeCap?
        @Named("strokeMiterAngle")
        public var strokeMiterAngle: Double?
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
        public var layoutAlign: Figma.SectionNode.LayoutAlign?
        @Named("layoutGrow")
        public var layoutGrow: Double?
        @Named("layoutPositioning")
        public var layoutPositioning: Figma.SectionNode.LayoutPositioning?
        @Named("minWidth")
        public var minWidth: Double?
        @Named("maxWidth")
        public var maxWidth: Double?
        @Named("minHeight")
        public var minHeight: Double?
        @Named("maxHeight")
        public var maxHeight: Double?
        @Named("layoutSizingHorizontal")
        public var layoutSizingHorizontal: Figma.SectionNode.LayoutSizingHorizontal?
        @Named("layoutSizingVertical")
        public var layoutSizingVertical: Figma.SectionNode.LayoutSizingVertical?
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
        public var gridChildHorizontalAlign: Figma.SectionNode.GridChildHorizontalAlign?
        @Named("gridChildVerticalAlign")
        public var gridChildVerticalAlign: Figma.SectionNode.GridChildVerticalAlign?
        @Named("gridRowSpan")
        public var gridRowSpan: Double?
        @Named("gridColumnSpan")
        public var gridColumnSpan: Double?
        @Named("gridRowAnchorIndex")
        public var gridRowAnchorIndex: Double?
        @Named("gridColumnAnchorIndex")
        public var gridColumnAnchorIndex: Double?
        @Named("devStatus")
        public var devStatus: Figma.SectionNode.DevStatus?

        @inline(never)
        public init(
            type: String,
            sectionContentsHidden: Bool,
            id: String,
            name: String,
            scrollBehavior: Figma.SectionNode.ScrollBehavior,
            fills: [Figma.Paint],
            children: [Figma.SubcanvasNode],
            visible: Bool? = nil,
            locked: Bool? = nil,
            isFixed: Bool? = nil,
            rotation: Double? = nil,
            componentPropertyReferences: [String: String]? = nil,
            pluginData: JSON? = nil,
            sharedPluginData: JSON? = nil,
            boundVariables: Figma.SectionNode.BoundVariables? = nil,
            explicitVariableModes: [String: String]? = nil,
            styles: [String: String]? = nil,
            strokes: [Figma.Paint]? = nil,
            strokeWeight: Double? = nil,
            strokeAlign: Figma.SectionNode.StrokeAlign? = nil,
            strokeJoin: Figma.SectionNode.StrokeJoin? = nil,
            strokeDashes: [Double]? = nil,
            fillOverrideTable: [String: Figma.PaintOverride?]? = nil,
            fillGeometry: [Figma.PathValue]? = nil,
            strokeGeometry: [Figma.PathValue]? = nil,
            strokeCap: Figma.SectionNode.StrokeCap? = nil,
            strokeMiterAngle: Double? = nil,
            absoluteBoundingBox: Figma.Rectangle? = nil,
            absoluteRenderBounds: Figma.Rectangle? = nil,
            preserveRatio: Bool? = nil,
            constraints: Figma.LayoutConstraint? = nil,
            relativeTransform: [[Double]]? = nil,
            size: Figma.Vector? = nil,
            layoutAlign: Figma.SectionNode.LayoutAlign? = nil,
            layoutGrow: Double? = nil,
            layoutPositioning: Figma.SectionNode.LayoutPositioning? = nil,
            minWidth: Double? = nil,
            maxWidth: Double? = nil,
            minHeight: Double? = nil,
            maxHeight: Double? = nil,
            layoutSizingHorizontal: Figma.SectionNode.LayoutSizingHorizontal? = nil,
            layoutSizingVertical: Figma.SectionNode.LayoutSizingVertical? = nil,
            gridRowCount: Double? = nil,
            gridColumnCount: Double? = nil,
            gridRowGap: Double? = nil,
            gridColumnGap: Double? = nil,
            gridColumnsSizing: String? = nil,
            gridRowsSizing: String? = nil,
            gridChildHorizontalAlign: Figma.SectionNode.GridChildHorizontalAlign? = nil,
            gridChildVerticalAlign: Figma.SectionNode.GridChildVerticalAlign? = nil,
            gridRowSpan: Double? = nil,
            gridColumnSpan: Double? = nil,
            gridRowAnchorIndex: Double? = nil,
            gridColumnAnchorIndex: Double? = nil,
            devStatus: Figma.SectionNode.DevStatus? = nil
        ) {
            self.type = type
            self.sectionContentsHidden = sectionContentsHidden
            self.id = id
            self.name = name
            self.scrollBehavior = scrollBehavior
            self.fills = fills
            self.children = children
            self.visible = visible
            self.locked = locked
            self.isFixed = isFixed
            self.rotation = rotation
            self.componentPropertyReferences = componentPropertyReferences
            self.pluginData = pluginData
            self.sharedPluginData = sharedPluginData
            self.boundVariables = boundVariables
            self.explicitVariableModes = explicitVariableModes
            self.styles = styles
            self.strokes = strokes
            self.strokeWeight = strokeWeight
            self.strokeAlign = strokeAlign
            self.strokeJoin = strokeJoin
            self.strokeDashes = strokeDashes
            self.fillOverrideTable = fillOverrideTable
            self.fillGeometry = fillGeometry
            self.strokeGeometry = strokeGeometry
            self.strokeCap = strokeCap
            self.strokeMiterAngle = strokeMiterAngle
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
            self.devStatus = devStatus
        }
    }
}

extension Figma.SectionNode.ScrollBehavior {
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

extension Figma.SectionNode.BoundVariables {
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

extension Figma.SectionNode.BoundVariables {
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

extension Figma.SectionNode.BoundVariables {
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

extension Figma.SectionNode.StrokeAlign {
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

extension Figma.SectionNode.StrokeJoin {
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

extension Figma.SectionNode.StrokeCap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ROUND": .round
            case "SQUARE": .square
            case "LINE_ARROW": .lineArrow
            case "TRIANGLE_ARROW": .triangleArrow
            case "DIAMOND_FILLED": .diamondFilled
            case "CIRCLE_FILLED": .circleFilled
            case "TRIANGLE_FILLED": .triangleFilled
            case "WASHI_TAPE_1": .washiTape1
            case "WASHI_TAPE_2": .washiTape2
            case "WASHI_TAPE_3": .washiTape3
            case "WASHI_TAPE_4": .washiTape4
            case "WASHI_TAPE_5": .washiTape5
            case "WASHI_TAPE_6": .washiTape6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .round: "ROUND"
        case .square: "SQUARE"
        case .lineArrow: "LINE_ARROW"
        case .triangleArrow: "TRIANGLE_ARROW"
        case .diamondFilled: "DIAMOND_FILLED"
        case .circleFilled: "CIRCLE_FILLED"
        case .triangleFilled: "TRIANGLE_FILLED"
        case .washiTape1: "WASHI_TAPE_1"
        case .washiTape2: "WASHI_TAPE_2"
        case .washiTape3: "WASHI_TAPE_3"
        case .washiTape4: "WASHI_TAPE_4"
        case .washiTape5: "WASHI_TAPE_5"
        case .washiTape6: "WASHI_TAPE_6"
        case .other(let value): value
        }
    }
}

extension Figma.SectionNode.LayoutAlign {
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

extension Figma.SectionNode.LayoutPositioning {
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

extension Figma.SectionNode.LayoutSizingHorizontal {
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

extension Figma.SectionNode.LayoutSizingVertical {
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

extension Figma.SectionNode.GridChildHorizontalAlign {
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

extension Figma.SectionNode.GridChildVerticalAlign {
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

extension Figma.SectionNode.DevStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "READY_FOR_DEV": .readyForDev
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .readyForDev: "READY_FOR_DEV"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Figma.SectionNode.DevStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readyForDev
        case completed
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum ScrollBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrolls
        case fixed
        case stickyScrolls
        case other(String)
    }
}

extension Figma.SectionNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var size: Figma.SectionNode.BoundVariables.Size?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.SectionNode.BoundVariables.IndividualStrokeWeights?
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
        public var rectangleCornerRadii: Figma.SectionNode.BoundVariables.RectangleCornerRadii?

        @inline(never)
        public init(
            size: Figma.SectionNode.BoundVariables.Size? = nil,
            individualStrokeWeights: Figma.SectionNode.BoundVariables.IndividualStrokeWeights? = nil,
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
            rectangleCornerRadii: Figma.SectionNode.BoundVariables.RectangleCornerRadii? = nil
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

extension Figma.SectionNode {
    public enum StrokeAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inside
        case outside
        case center
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum StrokeJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miter
        case bevel
        case round
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum StrokeCap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case round
        case square
        case lineArrow
        case triangleArrow
        case diamondFilled
        case circleFilled
        case triangleFilled
        case washiTape1
        case washiTape2
        case washiTape3
        case washiTape4
        case washiTape5
        case washiTape6
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum LayoutAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case stretch
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum LayoutPositioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case absolute
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum LayoutSizingHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum LayoutSizingVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum GridChildHorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.SectionNode {
    public enum GridChildVerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.SectionNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevStatus: Hashable, Sendable, JSON.Coded {
        public var type: Figma.SectionNode.DevStatus.TypeValue
        public var description: String?

        public init(type: Figma.SectionNode.DevStatus.TypeValue, description: String? = nil) {
            self.type = type
            self.description = description
        }
    }
}
