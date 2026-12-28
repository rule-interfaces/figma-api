import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalVariable: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var key: String
        @Named("variableCollectionId")
        public var variableCollectionId: String
        @Named("resolvedType")
        public var resolvedType: Figma.LocalVariable.ResolvedType
        @Named("valuesByMode")
        public var valuesByMode: [String: Figma.LocalVariable.ValuesByMode]
        public var remote: Bool
        public var description: String
        @Named("hiddenFromPublishing")
        public var hiddenFromPublishing: Bool
        public var scopes: [Figma.LocalVariable.Scopes]
        @Named("codeSyntax")
        public var codeSyntax: Figma.VariableCodeSyntax
        @Named("deletedButReferenced")
        public var deletedButReferenced: Bool?

        public init(
            id: String,
            name: String,
            key: String,
            variableCollectionId: String,
            resolvedType: Figma.LocalVariable.ResolvedType,
            valuesByMode: [String: Figma.LocalVariable.ValuesByMode],
            remote: Bool,
            description: String,
            hiddenFromPublishing: Bool,
            scopes: [Figma.LocalVariable.Scopes],
            codeSyntax: Figma.VariableCodeSyntax,
            deletedButReferenced: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.key = key
            self.variableCollectionId = variableCollectionId
            self.resolvedType = resolvedType
            self.valuesByMode = valuesByMode
            self.remote = remote
            self.description = description
            self.hiddenFromPublishing = hiddenFromPublishing
            self.scopes = scopes
            self.codeSyntax = codeSyntax
            self.deletedButReferenced = deletedButReferenced
        }
    }
}

extension Figma.LocalVariable.ResolvedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOLEAN": .boolean
            case "FLOAT": .float
            case "STRING": .string
            case "COLOR": .color
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "BOOLEAN"
        case .float: "FLOAT"
        case .string: "STRING"
        case .color: "COLOR"
        case .other(let value): value
        }
    }
}

extension Figma.LocalVariable.ValuesByMode {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("VARIABLE_ALIAS") { return .variableAlias(try Figma.VariableAlias.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b", "a"]) { return .rgba(try Figma.RGBA.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .any(try Figma.VariableComposedColor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .rgba(let value): try Figma.RGBA.coder.json(value)
                case .variableAlias(let value): try Figma.VariableAlias.coder.json(value)
                case .any(let value): try Figma.VariableComposedColor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.LocalVariable.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_SCOPES": .allScopes
            case "TEXT_CONTENT": .textContent
            case "CORNER_RADIUS": .cornerRadius
            case "WIDTH_HEIGHT": .widthHeight
            case "GAP": .gap
            case "ALL_FILLS": .allFills
            case "FRAME_FILL": .frameFill
            case "SHAPE_FILL": .shapeFill
            case "TEXT_FILL": .textFill
            case "STROKE_COLOR": .strokeColor
            case "STROKE_FLOAT": .strokeFloat
            case "EFFECT_FLOAT": .effectFloat
            case "EFFECT_COLOR": .effectColor
            case "OPACITY": .opacity
            case "COLOR_OPACITY": .colorOpacity
            case "FONT_FAMILY": .fontFamily
            case "FONT_STYLE": .fontStyle
            case "FONT_WEIGHT": .fontWeight
            case "FONT_SIZE": .fontSize
            case "LINE_HEIGHT": .lineHeight
            case "LETTER_SPACING": .letterSpacing
            case "PARAGRAPH_SPACING": .paragraphSpacing
            case "PARAGRAPH_INDENT": .paragraphIndent
            case "FONT_VARIATIONS": .fontVariations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allScopes: "ALL_SCOPES"
        case .textContent: "TEXT_CONTENT"
        case .cornerRadius: "CORNER_RADIUS"
        case .widthHeight: "WIDTH_HEIGHT"
        case .gap: "GAP"
        case .allFills: "ALL_FILLS"
        case .frameFill: "FRAME_FILL"
        case .shapeFill: "SHAPE_FILL"
        case .textFill: "TEXT_FILL"
        case .strokeColor: "STROKE_COLOR"
        case .strokeFloat: "STROKE_FLOAT"
        case .effectFloat: "EFFECT_FLOAT"
        case .effectColor: "EFFECT_COLOR"
        case .opacity: "OPACITY"
        case .colorOpacity: "COLOR_OPACITY"
        case .fontFamily: "FONT_FAMILY"
        case .fontStyle: "FONT_STYLE"
        case .fontWeight: "FONT_WEIGHT"
        case .fontSize: "FONT_SIZE"
        case .lineHeight: "LINE_HEIGHT"
        case .letterSpacing: "LETTER_SPACING"
        case .paragraphSpacing: "PARAGRAPH_SPACING"
        case .paragraphIndent: "PARAGRAPH_INDENT"
        case .fontVariations: "FONT_VARIATIONS"
        case .other(let value): value
        }
    }
}

extension Figma.LocalVariable {
    public enum ResolvedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case float
        case string
        case color
        case other(String)
    }
}

extension Figma.LocalVariable {
    public enum ValuesByMode: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case text(String)
        indirect case rgba(Figma.RGBA)
        indirect case variableAlias(Figma.VariableAlias)
        indirect case any(Figma.VariableComposedColor)
        case other(JSON)
    }
}

extension Figma.LocalVariable {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allScopes
        case textContent
        case cornerRadius
        case widthHeight
        case gap
        case allFills
        case frameFill
        case shapeFill
        case textFill
        case strokeColor
        case strokeFloat
        case effectFloat
        case effectColor
        case opacity
        case colorOpacity
        case fontFamily
        case fontStyle
        case fontWeight
        case fontSize
        case lineHeight
        case letterSpacing
        case paragraphSpacing
        case paragraphIndent
        case fontVariations
        case other(String)
    }
}
