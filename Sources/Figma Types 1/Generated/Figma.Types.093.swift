import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayoutGrid: Hashable, Sendable, JSON.Coded {
        public var pattern: Figma.LayoutGrid.Pattern
        @Named("sectionSize")
        public var sectionSize: Double
        public var visible: Bool
        public var color: Figma.RGBA
        public var alignment: Figma.LayoutGrid.Alignment
        @Named("gutterSize")
        public var gutterSize: Double
        public var offset: Double
        public var count: Double
        @Named("boundVariables")
        public var boundVariables: Figma.LayoutGrid.BoundVariables?

        public init(
            pattern: Figma.LayoutGrid.Pattern,
            sectionSize: Double,
            visible: Bool,
            color: Figma.RGBA,
            alignment: Figma.LayoutGrid.Alignment,
            gutterSize: Double,
            offset: Double,
            count: Double,
            boundVariables: Figma.LayoutGrid.BoundVariables? = nil
        ) {
            self.pattern = pattern
            self.sectionSize = sectionSize
            self.visible = visible
            self.color = color
            self.alignment = alignment
            self.gutterSize = gutterSize
            self.offset = offset
            self.count = count
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.LayoutGrid.Pattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLUMNS": .columns
            case "ROWS": .rows
            case "GRID": .grid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .columns: "COLUMNS"
        case .rows: "ROWS"
        case .grid: "GRID"
        case .other(let value): value
        }
    }
}

extension Figma.LayoutGrid.Alignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIN": .min
            case "MAX": .max
            case "STRETCH": .stretch
            case "CENTER": .center
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "MIN"
        case .max: "MAX"
        case .stretch: "STRETCH"
        case .center: "CENTER"
        case .other(let value): value
        }
    }
}

extension Figma.LayoutGrid {
    public enum Pattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case columns
        case rows
        case grid
        case other(String)
    }
}

extension Figma.LayoutGrid {
    public enum Alignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case stretch
        case center
        case other(String)
    }
}

extension Figma.LayoutGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        @Named("gutterSize")
        public var gutterSize: Figma.VariableAlias?
        @Named("numSections")
        public var numSections: Figma.VariableAlias?
        @Named("sectionSize")
        public var sectionSize: Figma.VariableAlias?
        public var offset: Figma.VariableAlias?

        public init(gutterSize: Figma.VariableAlias? = nil, numSections: Figma.VariableAlias? = nil, sectionSize: Figma.VariableAlias? = nil, offset: Figma.VariableAlias? = nil) {
            self.gutterSize = gutterSize
            self.numSections = numSections
            self.sectionSize = sectionSize
            self.offset = offset
        }
    }
}
