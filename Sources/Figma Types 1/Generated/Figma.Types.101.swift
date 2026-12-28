import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeStyle: Hashable, Sendable, JSON.Coded {
        @Named("paragraphSpacing")
        public var paragraphSpacing: Double?
        @Named("paragraphIndent")
        public var paragraphIndent: Double?
        @Named("listSpacing")
        public var listSpacing: Double?
        @Named("textDecoration")
        public var textDecoration: Figma.TypeStyle.TextDecoration?
        @Named("fontVariantPosition")
        public var fontVariantPosition: Figma.TypeStyle.FontVariantPosition?
        @Named("textAutoResize")
        public var textAutoResize: Figma.TypeStyle.TextAutoResize?
        @Named("textTruncation")
        public var textTruncation: Figma.TypeStyle.TextTruncation?
        @Named("maxLines")
        public var maxLines: Double?
        @Named("lineHeightPx")
        public var lineHeightPx: Double?
        @Named("lineHeightPercent")
        public var lineHeightPercent: Double?
        @Named("lineHeightPercentFontSize")
        public var lineHeightPercentFontSize: Double?
        @Named("lineHeightUnit")
        public var lineHeightUnit: Figma.TypeStyle.LineHeightUnit?
        @Named("isOverrideOverTextStyle")
        public var isOverrideOverTextStyle: Bool?
        @Named("boundVariables")
        public var boundVariables: Figma.TypeStyle.BoundVariables?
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
        public var textCase: Figma.TypeStyle.TextCase?
        @Named("textAlignHorizontal")
        public var textAlignHorizontal: Figma.TypeStyle.TextAlignHorizontal?
        @Named("textAlignVertical")
        public var textAlignVertical: Figma.TypeStyle.TextAlignVertical?
        @Named("letterSpacing")
        public var letterSpacing: Double?
        public var fills: [Figma.Paint]?
        public var hyperlink: Figma.Hyperlink?
        @Named("opentypeFlags")
        public var opentypeFlags: [String: Double]?
        @Named("semanticWeight")
        public var semanticWeight: Figma.TypeStyle.SemanticWeight?
        @Named("semanticItalic")
        public var semanticItalic: Figma.TypeStyle.SemanticItalic?

        @inline(never)
        public init(
            paragraphSpacing: Double? = nil,
            paragraphIndent: Double? = nil,
            listSpacing: Double? = nil,
            textDecoration: Figma.TypeStyle.TextDecoration? = nil,
            fontVariantPosition: Figma.TypeStyle.FontVariantPosition? = nil,
            textAutoResize: Figma.TypeStyle.TextAutoResize? = nil,
            textTruncation: Figma.TypeStyle.TextTruncation? = nil,
            maxLines: Double? = nil,
            lineHeightPx: Double? = nil,
            lineHeightPercent: Double? = nil,
            lineHeightPercentFontSize: Double? = nil,
            lineHeightUnit: Figma.TypeStyle.LineHeightUnit? = nil,
            isOverrideOverTextStyle: Bool? = nil,
            boundVariables: Figma.TypeStyle.BoundVariables? = nil,
            fontFamily: String? = nil,
            fontPostScriptName: String? = nil,
            fontStyle: String? = nil,
            italic: Bool? = nil,
            fontWeight: Double? = nil,
            fontSize: Double? = nil,
            textCase: Figma.TypeStyle.TextCase? = nil,
            textAlignHorizontal: Figma.TypeStyle.TextAlignHorizontal? = nil,
            textAlignVertical: Figma.TypeStyle.TextAlignVertical? = nil,
            letterSpacing: Double? = nil,
            fills: [Figma.Paint]? = nil,
            hyperlink: Figma.Hyperlink? = nil,
            opentypeFlags: [String: Double]? = nil,
            semanticWeight: Figma.TypeStyle.SemanticWeight? = nil,
            semanticItalic: Figma.TypeStyle.SemanticItalic? = nil
        ) {
            self.paragraphSpacing = paragraphSpacing
            self.paragraphIndent = paragraphIndent
            self.listSpacing = listSpacing
            self.textDecoration = textDecoration
            self.fontVariantPosition = fontVariantPosition
            self.textAutoResize = textAutoResize
            self.textTruncation = textTruncation
            self.maxLines = maxLines
            self.lineHeightPx = lineHeightPx
            self.lineHeightPercent = lineHeightPercent
            self.lineHeightPercentFontSize = lineHeightPercentFontSize
            self.lineHeightUnit = lineHeightUnit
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

extension Figma.TypeStyle.TextDecoration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "STRIKETHROUGH": .strikethrough
            case "UNDERLINE": .underline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .strikethrough: "STRIKETHROUGH"
        case .underline: "UNDERLINE"
        case .other(let value): value
        }
    }
}

extension Figma.TypeStyle.FontVariantPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "SUPER": .`super`
            case "SUB": .sub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .`super`: "SUPER"
        case .sub: "SUB"
        case .other(let value): value
        }
    }
}

extension Figma.TypeStyle.TextAutoResize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "WIDTH_AND_HEIGHT": .widthAndHeight
            case "HEIGHT": .height
            case "TRUNCATE": .truncate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .widthAndHeight: "WIDTH_AND_HEIGHT"
        case .height: "HEIGHT"
        case .truncate: "TRUNCATE"
        case .other(let value): value
        }
    }
}

extension Figma.TypeStyle.TextTruncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENDING": .ending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .ending: "ENDING"
        case .other(let value): value
        }
    }
}

extension Figma.TypeStyle.LineHeightUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIXELS": .pixels
            case "FONT_SIZE_%": .fontSize
            case "INTRINSIC_%": .intrinsic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pixels: "PIXELS"
        case .fontSize: "FONT_SIZE_%"
        case .intrinsic: "INTRINSIC_%"
        case .other(let value): value
        }
    }
}

extension Figma.TypeStyle.TextCase {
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

extension Figma.TypeStyle.TextAlignHorizontal {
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

extension Figma.TypeStyle.TextAlignVertical {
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

extension Figma.TypeStyle.SemanticWeight {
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

extension Figma.TypeStyle.SemanticItalic {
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

extension Figma.TypeStyle {
    public enum TextDecoration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case strikethrough
        case underline
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum FontVariantPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case `super`
        case sub
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum TextAutoResize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case widthAndHeight
        case height
        case truncate
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum TextTruncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case ending
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum LineHeightUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pixels
        case fontSize
        case intrinsic
        case other(String)
    }
}

extension Figma.TypeStyle {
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
        @Named("lineHeight")
        public var lineHeight: Figma.VariableAlias?
        @Named("paragraphSpacing")
        public var paragraphSpacing: Figma.VariableAlias?
        @Named("paragraphIndent")
        public var paragraphIndent: Figma.VariableAlias?

        public init(
            fontFamily: Figma.VariableAlias? = nil,
            fontSize: Figma.VariableAlias? = nil,
            fontStyle: Figma.VariableAlias? = nil,
            fontWeight: Figma.VariableAlias? = nil,
            letterSpacing: Figma.VariableAlias? = nil,
            lineHeight: Figma.VariableAlias? = nil,
            paragraphSpacing: Figma.VariableAlias? = nil,
            paragraphIndent: Figma.VariableAlias? = nil
        ) {
            self.fontFamily = fontFamily
            self.fontSize = fontSize
            self.fontStyle = fontStyle
            self.fontWeight = fontWeight
            self.letterSpacing = letterSpacing
            self.lineHeight = lineHeight
            self.paragraphSpacing = paragraphSpacing
            self.paragraphIndent = paragraphIndent
        }
    }
}

extension Figma.TypeStyle {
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

extension Figma.TypeStyle {
    public enum TextAlignHorizontal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case center
        case justified
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum TextAlignVertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top
        case center
        case bottom
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum SemanticWeight: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bold
        case normal
        case other(String)
    }
}

extension Figma.TypeStyle {
    public enum SemanticItalic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case italic
        case normal
        case other(String)
    }
}
