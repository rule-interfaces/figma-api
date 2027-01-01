import Coder_Macros
public import Figma_Types_1
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceNode: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("componentId")
        public var componentId: String
        public var overrides: [Figma.Overrides]
        public var id: String
        public var name: String
        @Named("scrollBehavior")
        public var scrollBehavior: Figma.InstanceNode.ScrollBehavior
        @Named("blendMode")
        public var blendMode: Figma.InstanceNode.BlendMode
        public var children: [Figma.SubcanvasNode]
        @Named("clipsContent")
        public var clipsContent: Bool
        public var fills: [Figma.Paint]
        public var effects: [Figma.Effect]
        @Named("isExposedInstance")
        public var isExposedInstance: Bool?
        @Named("exposedInstances")
        public var exposedInstances: [String]?
        @Named("componentProperties")
        public var componentProperties: [String: Figma.ComponentProperty]?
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
        public var boundVariables: Figma.InstanceNode.BoundVariables?
        @Named("explicitVariableModes")
        public var explicitVariableModes: [String: String]?
        public var opacity: Double?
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
        public var layoutAlign: Figma.InstanceNode.LayoutAlign?
        @Named("layoutGrow")
        public var layoutGrow: Double?
        @Named("layoutPositioning")
        public var layoutPositioning: Figma.InstanceNode.LayoutPositioning?
        @Named("minWidth")
        public var minWidth: Double?
        @Named("maxWidth")
        public var maxWidth: Double?
        @Named("minHeight")
        public var minHeight: Double?
        @Named("maxHeight")
        public var maxHeight: Double?
        @Named("layoutSizingHorizontal")
        public var layoutSizingHorizontal: Figma.InstanceNode.LayoutSizingHorizontal?
        @Named("layoutSizingVertical")
        public var layoutSizingVertical: Figma.InstanceNode.LayoutSizingVertical?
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
        public var gridChildHorizontalAlign: Figma.InstanceNode.GridChildHorizontalAlign?
        @Named("gridChildVerticalAlign")
        public var gridChildVerticalAlign: Figma.InstanceNode.GridChildVerticalAlign?
        @Named("gridRowSpan")
        public var gridRowSpan: Double?
        @Named("gridColumnSpan")
        public var gridColumnSpan: Double?
        @Named("gridRowAnchorIndex")
        public var gridRowAnchorIndex: Double?
        @Named("gridColumnAnchorIndex")
        public var gridColumnAnchorIndex: Double?
        public var background: [Figma.Paint]?
        @Named("backgroundColor")
        public var backgroundColor: Figma.RGBA?
        @Named("layoutGrids")
        public var layoutGrids: [Figma.LayoutGrid]?
        @Named("overflowDirection")
        public var overflowDirection: Figma.InstanceNode.OverflowDirection?
        @Named("layoutMode")
        public var layoutMode: Figma.InstanceNode.LayoutMode?
        @Named("primaryAxisSizingMode")
        public var primaryAxisSizingMode: Figma.InstanceNode.PrimaryAxisSizingMode?
        @Named("counterAxisSizingMode")
        public var counterAxisSizingMode: Figma.InstanceNode.CounterAxisSizingMode?
        @Named("primaryAxisAlignItems")
        public var primaryAxisAlignItems: Figma.InstanceNode.PrimaryAxisAlignItems?
        @Named("counterAxisAlignItems")
        public var counterAxisAlignItems: Figma.InstanceNode.CounterAxisAlignItems?
        @Named("paddingLeft")
        public var paddingLeft: Double?
        @Named("paddingRight")
        public var paddingRight: Double?
        @Named("paddingTop")
        public var paddingTop: Double?
        @Named("paddingBottom")
        public var paddingBottom: Double?
        @Named("itemSpacing")
        public var itemSpacing: Double?
        @Named("itemReverseZIndex")
        public var itemReverseZIndex: Bool?
        @Named("strokesIncludedInLayout")
        public var strokesIncludedInLayout: Bool?
        @Named("layoutWrap")
        public var layoutWrap: Figma.InstanceNode.LayoutWrap?
        @Named("counterAxisSpacing")
        public var counterAxisSpacing: Double?
        @Named("counterAxisAlignContent")
        public var counterAxisAlignContent: Figma.InstanceNode.CounterAxisAlignContent?
        @Named("cornerRadius")
        public var cornerRadius: Double?
        @Named("cornerSmoothing")
        public var cornerSmoothing: Double?
        @Named("rectangleCornerRadii")
        public var rectangleCornerRadii: [Double]?
        public var styles: [String: String]?
        public var strokes: [Figma.Paint]?
        @Named("strokeWeight")
        public var strokeWeight: Double?
        @Named("strokeAlign")
        public var strokeAlign: Figma.InstanceNode.StrokeAlign?
        @Named("strokeJoin")
        public var strokeJoin: Figma.InstanceNode.StrokeJoin?
        @Named("strokeDashes")
        public var strokeDashes: [Double]?
        @Named("fillOverrideTable")
        public var fillOverrideTable: [String: Figma.PaintOverride?]?
        @Named("fillGeometry")
        public var fillGeometry: [Figma.PathValue]?
        @Named("strokeGeometry")
        public var strokeGeometry: [Figma.PathValue]?
        @Named("strokeCap")
        public var strokeCap: Figma.InstanceNode.StrokeCap?
        @Named("strokeMiterAngle")
        public var strokeMiterAngle: Double?
        @Named("exportSettings")
        public var exportSettings: [Figma.ExportSetting]?
        @Named("isMask")
        public var isMask: Bool?
        @Named("maskType")
        public var maskType: Figma.InstanceNode.MaskType?
        @Named("isMaskOutline")
        public var isMaskOutline: Bool?
        @Named("transitionNodeID")
        public var transitionNodeId: String?
        @Named("transitionDuration")
        public var transitionDuration: Double?
        @Named("transitionEasing")
        public var transitionEasing: Figma.InstanceNode.TransitionEasing?
        public var interactions: [Figma.Interaction]?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.StrokeWeights?
        @Named("devStatus")
        public var devStatus: Figma.InstanceNode.DevStatus?

        @inline(never)
        public init(
            type: String,
            componentId: String,
            overrides: [Figma.Overrides],
            id: String,
            name: String,
            scrollBehavior: Figma.InstanceNode.ScrollBehavior,
            blendMode: Figma.InstanceNode.BlendMode,
            children: [Figma.SubcanvasNode],
            clipsContent: Bool,
            fills: [Figma.Paint],
            effects: [Figma.Effect],
            isExposedInstance: Bool? = nil,
            exposedInstances: [String]? = nil,
            componentProperties: [String: Figma.ComponentProperty]? = nil,
            visible: Bool? = nil,
            locked: Bool? = nil,
            isFixed: Bool? = nil,
            rotation: Double? = nil,
            componentPropertyReferences: [String: String]? = nil,
            pluginData: JSON? = nil,
            sharedPluginData: JSON? = nil,
            boundVariables: Figma.InstanceNode.BoundVariables? = nil,
            explicitVariableModes: [String: String]? = nil,
            opacity: Double? = nil,
            absoluteBoundingBox: Figma.Rectangle? = nil,
            absoluteRenderBounds: Figma.Rectangle? = nil,
            preserveRatio: Bool? = nil,
            constraints: Figma.LayoutConstraint? = nil,
            relativeTransform: [[Double]]? = nil,
            size: Figma.Vector? = nil,
            layoutAlign: Figma.InstanceNode.LayoutAlign? = nil,
            layoutGrow: Double? = nil,
            layoutPositioning: Figma.InstanceNode.LayoutPositioning? = nil,
            minWidth: Double? = nil,
            maxWidth: Double? = nil,
            minHeight: Double? = nil,
            maxHeight: Double? = nil,
            layoutSizingHorizontal: Figma.InstanceNode.LayoutSizingHorizontal? = nil,
            layoutSizingVertical: Figma.InstanceNode.LayoutSizingVertical? = nil,
            gridRowCount: Double? = nil,
            gridColumnCount: Double? = nil,
            gridRowGap: Double? = nil,
            gridColumnGap: Double? = nil,
            gridColumnsSizing: String? = nil,
            gridRowsSizing: String? = nil,
            gridChildHorizontalAlign: Figma.InstanceNode.GridChildHorizontalAlign? = nil,
            gridChildVerticalAlign: Figma.InstanceNode.GridChildVerticalAlign? = nil,
            gridRowSpan: Double? = nil,
            gridColumnSpan: Double? = nil,
            gridRowAnchorIndex: Double? = nil,
            gridColumnAnchorIndex: Double? = nil,
            background: [Figma.Paint]? = nil,
            backgroundColor: Figma.RGBA? = nil,
            layoutGrids: [Figma.LayoutGrid]? = nil,
            overflowDirection: Figma.InstanceNode.OverflowDirection? = nil,
            layoutMode: Figma.InstanceNode.LayoutMode? = nil,
            primaryAxisSizingMode: Figma.InstanceNode.PrimaryAxisSizingMode? = nil,
            counterAxisSizingMode: Figma.InstanceNode.CounterAxisSizingMode? = nil,
            primaryAxisAlignItems: Figma.InstanceNode.PrimaryAxisAlignItems? = nil,
            counterAxisAlignItems: Figma.InstanceNode.CounterAxisAlignItems? = nil,
            paddingLeft: Double? = nil,
            paddingRight: Double? = nil,
            paddingTop: Double? = nil,
            paddingBottom: Double? = nil,
            itemSpacing: Double? = nil,
            itemReverseZIndex: Bool? = nil,
            strokesIncludedInLayout: Bool? = nil,
            layoutWrap: Figma.InstanceNode.LayoutWrap? = nil,
            counterAxisSpacing: Double? = nil,
            counterAxisAlignContent: Figma.InstanceNode.CounterAxisAlignContent? = nil,
            cornerRadius: Double? = nil,
            cornerSmoothing: Double? = nil,
            rectangleCornerRadii: [Double]? = nil,
            styles: [String: String]? = nil,
            strokes: [Figma.Paint]? = nil,
            strokeWeight: Double? = nil,
            strokeAlign: Figma.InstanceNode.StrokeAlign? = nil,
            strokeJoin: Figma.InstanceNode.StrokeJoin? = nil,
            strokeDashes: [Double]? = nil,
            fillOverrideTable: [String: Figma.PaintOverride?]? = nil,
            fillGeometry: [Figma.PathValue]? = nil,
            strokeGeometry: [Figma.PathValue]? = nil,
            strokeCap: Figma.InstanceNode.StrokeCap? = nil,
            strokeMiterAngle: Double? = nil,
            exportSettings: [Figma.ExportSetting]? = nil,
            isMask: Bool? = nil,
            maskType: Figma.InstanceNode.MaskType? = nil,
            isMaskOutline: Bool? = nil,
            transitionNodeId: String? = nil,
            transitionDuration: Double? = nil,
            transitionEasing: Figma.InstanceNode.TransitionEasing? = nil,
            interactions: [Figma.Interaction]? = nil,
            individualStrokeWeights: Figma.StrokeWeights? = nil,
            devStatus: Figma.InstanceNode.DevStatus? = nil
        ) {
            self.type = type
            self.componentId = componentId
            self.overrides = overrides
            self.id = id
            self.name = name
            self.scrollBehavior = scrollBehavior
            self.blendMode = blendMode
            self.children = children
            self.clipsContent = clipsContent
            self.fills = fills
            self.effects = effects
            self.isExposedInstance = isExposedInstance
            self.exposedInstances = exposedInstances
            self.componentProperties = componentProperties
            self.visible = visible
            self.locked = locked
            self.isFixed = isFixed
            self.rotation = rotation
            self.componentPropertyReferences = componentPropertyReferences
            self.pluginData = pluginData
            self.sharedPluginData = sharedPluginData
            self.boundVariables = boundVariables
            self.explicitVariableModes = explicitVariableModes
            self.opacity = opacity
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
            self.background = background
            self.backgroundColor = backgroundColor
            self.layoutGrids = layoutGrids
            self.overflowDirection = overflowDirection
            self.layoutMode = layoutMode
            self.primaryAxisSizingMode = primaryAxisSizingMode
            self.counterAxisSizingMode = counterAxisSizingMode
            self.primaryAxisAlignItems = primaryAxisAlignItems
            self.counterAxisAlignItems = counterAxisAlignItems
            self.paddingLeft = paddingLeft
            self.paddingRight = paddingRight
            self.paddingTop = paddingTop
            self.paddingBottom = paddingBottom
            self.itemSpacing = itemSpacing
            self.itemReverseZIndex = itemReverseZIndex
            self.strokesIncludedInLayout = strokesIncludedInLayout
            self.layoutWrap = layoutWrap
            self.counterAxisSpacing = counterAxisSpacing
            self.counterAxisAlignContent = counterAxisAlignContent
            self.cornerRadius = cornerRadius
            self.cornerSmoothing = cornerSmoothing
            self.rectangleCornerRadii = rectangleCornerRadii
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
            self.exportSettings = exportSettings
            self.isMask = isMask
            self.maskType = maskType
            self.isMaskOutline = isMaskOutline
            self.transitionNodeId = transitionNodeId
            self.transitionDuration = transitionDuration
            self.transitionEasing = transitionEasing
            self.interactions = interactions
            self.individualStrokeWeights = individualStrokeWeights
            self.devStatus = devStatus
        }
    }
}

extension Figma.InstanceNode.ScrollBehavior {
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

extension Figma.InstanceNode.BoundVariables {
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

extension Figma.InstanceNode.BoundVariables {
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

extension Figma.InstanceNode.BoundVariables {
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

extension Figma.InstanceNode.BlendMode {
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

extension Figma.InstanceNode.LayoutAlign {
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

extension Figma.InstanceNode.LayoutPositioning {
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

extension Figma.InstanceNode.LayoutSizingHorizontal {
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

extension Figma.InstanceNode.LayoutSizingVertical {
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

extension Figma.InstanceNode.GridChildHorizontalAlign {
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

extension Figma.InstanceNode.GridChildVerticalAlign {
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

extension Figma.InstanceNode.OverflowDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HORIZONTAL_SCROLLING": .horizontalScrolling
            case "VERTICAL_SCROLLING": .verticalScrolling
            case "HORIZONTAL_AND_VERTICAL_SCROLLING": .horizontalAndVerticalScrolling
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .horizontalScrolling: "HORIZONTAL_SCROLLING"
        case .verticalScrolling: "VERTICAL_SCROLLING"
        case .horizontalAndVerticalScrolling: "HORIZONTAL_AND_VERTICAL_SCROLLING"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.LayoutMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "HORIZONTAL": .horizontal
            case "VERTICAL": .vertical
            case "GRID": .grid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .horizontal: "HORIZONTAL"
        case .vertical: "VERTICAL"
        case .grid: "GRID"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.PrimaryAxisSizingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.CounterAxisSizingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.PrimaryAxisAlignItems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIN": .min
            case "CENTER": .center
            case "MAX": .max
            case "SPACE_BETWEEN": .spaceBetween
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "MIN"
        case .center: "CENTER"
        case .max: "MAX"
        case .spaceBetween: "SPACE_BETWEEN"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.CounterAxisAlignItems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIN": .min
            case "CENTER": .center
            case "MAX": .max
            case "BASELINE": .baseline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "MIN"
        case .center: "CENTER"
        case .max: "MAX"
        case .baseline: "BASELINE"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.LayoutWrap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_WRAP": .noWrap
            case "WRAP": .wrap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noWrap: "NO_WRAP"
        case .wrap: "WRAP"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.CounterAxisAlignContent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "SPACE_BETWEEN": .spaceBetween
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .spaceBetween: "SPACE_BETWEEN"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.StrokeAlign {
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

extension Figma.InstanceNode.StrokeJoin {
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

extension Figma.InstanceNode.StrokeCap {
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

extension Figma.InstanceNode.MaskType {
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

extension Figma.InstanceNode.TransitionEasing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EASE_IN": .easeIn
            case "EASE_OUT": .easeOut
            case "EASE_IN_AND_OUT": .easeInAndOut
            case "LINEAR": .linear
            case "EASE_IN_BACK": .easeInBack
            case "EASE_OUT_BACK": .easeOutBack
            case "EASE_IN_AND_OUT_BACK": .easeInAndOutBack
            case "CUSTOM_CUBIC_BEZIER": .customCubicBezier
            case "GENTLE": .gentle
            case "QUICK": .quick
            case "BOUNCY": .bouncy
            case "SLOW": .slow
            case "CUSTOM_SPRING": .customSpring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .easeIn: "EASE_IN"
        case .easeOut: "EASE_OUT"
        case .easeInAndOut: "EASE_IN_AND_OUT"
        case .linear: "LINEAR"
        case .easeInBack: "EASE_IN_BACK"
        case .easeOutBack: "EASE_OUT_BACK"
        case .easeInAndOutBack: "EASE_IN_AND_OUT_BACK"
        case .customCubicBezier: "CUSTOM_CUBIC_BEZIER"
        case .gentle: "GENTLE"
        case .quick: "QUICK"
        case .bouncy: "BOUNCY"
        case .slow: "SLOW"
        case .customSpring: "CUSTOM_SPRING"
        case .other(let value): value
        }
    }
}

extension Figma.InstanceNode.DevStatus.TypeValue {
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

extension Figma.InstanceNode.DevStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readyForDev
        case completed
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum ScrollBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrolls
        case fixed
        case stickyScrolls
        case other(String)
    }
}

extension Figma.InstanceNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var size: Figma.InstanceNode.BoundVariables.Size?
        @Named("individualStrokeWeights")
        public var individualStrokeWeights: Figma.InstanceNode.BoundVariables.IndividualStrokeWeights?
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
        public var rectangleCornerRadii: Figma.InstanceNode.BoundVariables.RectangleCornerRadii?

        @inline(never)
        public init(
            size: Figma.InstanceNode.BoundVariables.Size? = nil,
            individualStrokeWeights: Figma.InstanceNode.BoundVariables.IndividualStrokeWeights? = nil,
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
            rectangleCornerRadii: Figma.InstanceNode.BoundVariables.RectangleCornerRadii? = nil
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

extension Figma.InstanceNode {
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

extension Figma.InstanceNode {
    public enum LayoutAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case stretch
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum LayoutPositioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case absolute
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum LayoutSizingHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum LayoutSizingVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case hug
        case fill
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum GridChildHorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum GridChildVerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case min
        case center
        case max
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum OverflowDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case horizontalScrolling
        case verticalScrolling
        case horizontalAndVerticalScrolling
        case none
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum LayoutMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case horizontal
        case vertical
        case grid
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum PrimaryAxisSizingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case auto
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum CounterAxisSizingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case auto
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum PrimaryAxisAlignItems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case center
        case max
        case spaceBetween
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum CounterAxisAlignItems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case center
        case max
        case baseline
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum LayoutWrap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noWrap
        case wrap
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum CounterAxisAlignContent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case spaceBetween
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum StrokeAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inside
        case outside
        case center
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum StrokeJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miter
        case bevel
        case round
        case other(String)
    }
}

extension Figma.InstanceNode {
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

extension Figma.InstanceNode {
    public enum MaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alpha
        case vector
        case luminance
        case other(String)
    }
}

extension Figma.InstanceNode {
    public enum TransitionEasing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case easeIn
        case easeOut
        case easeInAndOut
        case linear
        case easeInBack
        case easeOutBack
        case easeInAndOutBack
        case customCubicBezier
        case gentle
        case quick
        case bouncy
        case slow
        case customSpring
        case other(String)
    }
}

extension Figma.InstanceNode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevStatus: Hashable, Sendable, JSON.Coded {
        public var type: Figma.InstanceNode.DevStatus.TypeValue
        public var description: String?

        public init(type: Figma.InstanceNode.DevStatus.TypeValue, description: String? = nil) {
            self.type = type
            self.description = description
        }
    }
}
