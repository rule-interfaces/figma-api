import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextPathTypeStyle: Hashable, Sendable, JSON.Coded {
        @Named("isOverrideOverTextStyle")
        public var isOverrideOverTextStyle: Bool?
        @Named("boundVariables")
        public var boundVariables: Figma.TextPathTypeStyle.BoundVariables?
        @Named("fontFamily")
        public var fontFamily: String?
        @Named("fontPostScriptName")
        public var fontPostScriptName: String?
        @Named("fontStyle")
        public var fontStyle: String?
        public var italic: Bool?
        @Named("fontWeight")
        public var fontWeight: Double?
        @Named("fontSize")
        public var fontSize: Double?
        @Named("textCase")
        public var textCase: Figma.TextPathTypeStyle.TextCase?
        @Named("textAlignHorizontal")
        public var textAlignHorizontal: Figma.TextPathTypeStyle.TextAlignHorizontal?
        @Named("textAlignVertical")
        public var textAlignVertical: Figma.TextPathTypeStyle.TextAlignVertical?
        @Named("letterSpacing")
        public var letterSpacing: Double?
        public var fills: [Figma.Paint]?
        public var hyperlink: Figma.Hyperlink?
        @Named("opentypeFlags")
        public var opentypeFlags: [String: Double]?
        @Named("semanticWeight")
        public var semanticWeight: Figma.TextPathTypeStyle.SemanticWeight?
        @Named("semanticItalic")
        public var semanticItalic: Figma.TextPathTypeStyle.SemanticItalic?

        public init(
            isOverrideOverTextStyle: Bool? = nil,
            boundVariables: Figma.TextPathTypeStyle.BoundVariables? = nil,
            fontFamily: String? = nil,
            fontPostScriptName: String? = nil,
            fontStyle: String? = nil,
            italic: Bool? = nil,
            fontWeight: Double? = nil,
            fontSize: Double? = nil,
            textCase: Figma.TextPathTypeStyle.TextCase? = nil,
            textAlignHorizontal: Figma.TextPathTypeStyle.TextAlignHorizontal? = nil,
            textAlignVertical: Figma.TextPathTypeStyle.TextAlignVertical? = nil,
            letterSpacing: Double? = nil,
            fills: [Figma.Paint]? = nil,
            hyperlink: Figma.Hyperlink? = nil,
            opentypeFlags: [String: Double]? = nil,
            semanticWeight: Figma.TextPathTypeStyle.SemanticWeight? = nil,
            semanticItalic: Figma.TextPathTypeStyle.SemanticItalic? = nil
        ) {
            self.isOverrideOverTextStyle = isOverrideOverTextStyle
            self.boundVariables = boundVariables
            self.fontFamily = fontFamily
            self.fontPostScriptName = fontPostScriptName
            self.fontStyle = fontStyle
            self.italic = italic
            self.fontWeight = fontWeight
            self.fontSize = fontSize
            self.textCase = textCase
            self.textAlignHorizontal = textAlignHorizontal
            self.textAlignVertical = textAlignVertical
            self.letterSpacing = letterSpacing
            self.fills = fills
            self.hyperlink = hyperlink
            self.opentypeFlags = opentypeFlags
            self.semanticWeight = semanticWeight
            self.semanticItalic = semanticItalic
        }
    }
}

extension Figma.TextPathTypeStyle.TextCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORIGINAL": .original
            case "UPPER": .upper
            case "LOWER": .lower
            case "TITLE": .title
            case "SMALL_CAPS": .smallCaps
            case "SMALL_CAPS_FORCED": .smallCapsForced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .original: "ORIGINAL"
        case .upper: "UPPER"
        case .lower: "LOWER"
        case .title: "TITLE"
        case .smallCaps: "SMALL_CAPS"
        case .smallCapsForced: "SMALL_CAPS_FORCED"
        case .other(let value): value
        }
    }
}

extension Figma.TextPathTypeStyle.TextAlignHorizontal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            case "CENTER": .center
            case "JUSTIFIED": .justified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .center: "CENTER"
        case .justified: "JUSTIFIED"
        case .other(let value): value
        }
    }
}

extension Figma.TextPathTypeStyle.TextAlignVertical {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOP": .top
            case "CENTER": .center
            case "BOTTOM": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top: "TOP"
        case .center: "CENTER"
        case .bottom: "BOTTOM"
        case .other(let value): value
        }
    }
}

extension Figma.TextPathTypeStyle.SemanticWeight {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOLD": .bold
            case "NORMAL": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bold: "BOLD"
        case .normal: "NORMAL"
        case .other(let value): value
        }
    }
}

extension Figma.TextPathTypeStyle.SemanticItalic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITALIC": .italic
            case "NORMAL": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .italic: "ITALIC"
        case .normal: "NORMAL"
        case .other(let value): value
        }
    }
}

extension Figma.TextPathTypeStyle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        @Named("fontFamily")
        public var fontFamily: Figma.VariableAlias?
        @Named("fontSize")
        public var fontSize: Figma.VariableAlias?
        @Named("fontStyle")
        public var fontStyle: Figma.VariableAlias?
        @Named("fontWeight")
        public var fontWeight: Figma.VariableAlias?
        @Named("letterSpacing")
        public var letterSpacing: Figma.VariableAlias?

        public init(
            fontFamily: Figma.VariableAlias? = nil,
            fontSize: Figma.VariableAlias? = nil,
            fontStyle: Figma.VariableAlias? = nil,
            fontWeight: Figma.VariableAlias? = nil,
            letterSpacing: Figma.VariableAlias? = nil
        ) {
            self.fontFamily = fontFamily
            self.fontSize = fontSize
            self.fontStyle = fontStyle
            self.fontWeight = fontWeight
            self.letterSpacing = letterSpacing
        }
    }
}

extension Figma.TextPathTypeStyle {
    public enum TextCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case original
        case upper
        case lower
        case title
        case smallCaps
        case smallCapsForced
        case other(String)
    }
}

extension Figma.TextPathTypeStyle {
    public enum TextAlignHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case center
        case justified
        case other(String)
    }
}

extension Figma.TextPathTypeStyle {
    public enum TextAlignVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top
        case center
        case bottom
        case other(String)
    }
}

extension Figma.TextPathTypeStyle {
    public enum SemanticWeight: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bold
        case normal
        case other(String)
    }
}

extension Figma.TextPathTypeStyle {
    public enum SemanticItalic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case italic
        case normal
        case other(String)
    }
}
