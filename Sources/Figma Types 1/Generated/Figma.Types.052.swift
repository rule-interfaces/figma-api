import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableCellNode: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var name: String
        @Named("scrollBehavior")
        public var scrollBehavior: Figma.TableCellNode.ScrollBehavior
        public var fills: [Figma.Paint]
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
        public var boundVariables: Figma.TableCellNode.BoundVariables?
        @Named("explicitVariableModes")
        public var explicitVariableModes: [String: String]?
        public var styles: [String: String]?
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
        public var layoutAlign: Figma.TableCellNode.LayoutAlign?
        @Named("layoutGrow")
        public var layoutGrow: Double?
        @Named("layoutPositioning")
        public var layoutPositioning: Figma.TableCellNode.LayoutPositioning?
        @Named("minWidth")
        public var minWidth: Double?
        @Named("maxWidth")
        public var maxWidth: Double?
        @Named("minHeight")
        public var minHeight: Double?
        @Named("maxHeight")
        public var maxHeight: Double?
        @Named("layoutSizingHorizontal")
        public var layoutSizingHorizontal: Figma.TableCellNode.LayoutSizingHorizontal?
        @Named("layoutSizingVertical")
        public var layoutSizingVertical: Figma.TableCellNode.LayoutSizingVertical?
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
        public var gridChildHorizontalAlign: Figma.TableCellNode.GridChildHorizontalAlign?
        @Named("gridChildVerticalAlign")
        public var gridChildVerticalAlign: Figma.TableCellNode.GridChildVerticalAlign?
        @Named("gridRowSpan")
        public var gridRowSpan: Double?
        @Named("gridColumnSpan")
        public var gridColumnSpan: Double?
        @Named("gridRowAnchorIndex")
        public var gridRowAnchorIndex: Double?
        @Named("gridColumnAnchorIndex")
        public var gridColumnAnchorIndex: Double?

        @inline(never)
        public init(
            type: String,
            id: String,
            name: String,
            scrollBehavior: Figma.TableCellNode.ScrollBehavior,
            fills: [Figma.Paint],
            characters: String,
            visible: Bool? = nil,
            locked: Bool? = nil,
            isFixed: Bool? = nil,
            rotation: Double? = nil,
            componentPropertyReferences: [String: String]? = nil,
            pluginData: JSON? = nil,
            sharedPluginData: JSON? = nil,
            boundVariables: Figma.TableCellNode.BoundVariables? = nil,
            explicitVariableModes: [String: String]? = nil,
            styles: [String: String]? = nil,
            absoluteBoundingBox: Figma.Rectangle? = nil,
            absoluteRenderBounds: Figma.Rectangle? = nil,
            preserveRatio: Bool? = nil,
            constraints: Figma.LayoutConstraint? = nil,
            relativeTransform: [[Double]]? = nil,
            size: Figma.Vector? = nil,
            layoutAlign: Figma.TableCellNode.LayoutAlign? = nil,
            layoutGrow: Double? = nil,
            layoutPositioning: Figma.TableCellNode.LayoutPositioning? = nil,
            minWidth: Double? = nil,
            maxWidth: Double? = nil,
            minHeight: Double? = nil,
            maxHeight: Double? = nil,
            layoutSizingHorizontal: Figma.TableCellNode.LayoutSizingHorizontal? = nil,
            layoutSizingVertical: Figma.TableCellNode.LayoutSizingVertical? = nil,
            gridRowCount: Double? = nil,
            gridColumnCount: Double? = nil,
            gridRowGap: Double? = nil,
            gridColumnGap: Double? = nil,
            gridColumnsSizing: String? = nil,
            gridRowsSizing: String? = nil,
            gridChildHorizontalAlign: Figma.TableCellNode.GridChildHorizontalAlign? = nil,
            gridChildVerticalAlign: Figma.TableCellNode.GridChildVerticalAlign? = nil,
            gridRowSpan: Double? = nil,
            gridColumnSpan: Double? = nil,
            gridRowAnchorIndex: Double? = nil,
            gridColumnAnchorIndex: Double? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.scrollBehavior = scrollBehavior
            self.fills = fills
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
            self.styles = styles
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
        }
    }
}

extension Figma.TableCellNode.ScrollBehavior {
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

extension Figma.TableCellNode.BoundVariables {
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

extension Figma.TableCellNode.BoundVariables {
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

extension Figma.TableCellNode.BoundVariables {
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

extension Figma.TableCellNode.LayoutAlign {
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

extension Figma.TableCellNode.LayoutPositioning {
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

extension Figma.TableCellNode.LayoutSizingHorizontal {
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

extension Figma.TableCellNode.LayoutSizingVertical {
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

extension Figma.TableCellNode.GridChildHorizontalAlign {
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

extension Figma.TableCellNode.GridChildVerticalAlign {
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

extension Figma.TableCellNode {
    public enum ScrollBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrolls
        case fixed
        case stickyScrolls
        case other(String)
    }
}

extension Figma.TableCellNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var size: Figma.TableCellNode.BoundVariables.Size?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.TableCellNode.BoundVariables.IndividualStrokeWeights?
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
        public var rectangleCornerRadii: Figma.TableCellNode.BoundVariables.RectangleCornerRadii?

        @inline(never)
        public init(
            size: Figma.TableCellNode.BoundVariables.Size? = nil,
            individualStrokeWeights: Figma.TableCellNode.BoundVariables.IndividualStrokeWeights? = nil,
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
            rectangleCornerRadii: Figma.TableCellNode.BoundVariables.RectangleCornerRadii? = nil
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

extension Figma.TableCellNode {
    public enum LayoutAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case stretch
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.TableCellNode {
    public enum LayoutPositioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case absolute
        case other(String)
    }
}

extension Figma.TableCellNode {
    public enum LayoutSizingHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.TableCellNode {
    public enum LayoutSizingVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.TableCellNode {
    public enum GridChildHorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.TableCellNode {
    public enum GridChildVerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}
