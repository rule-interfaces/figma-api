import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableCreate: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableCreate.Action
        public var name: String
        @Named("variableCollectionId")
        public var variableCollectionId: String
        @Named("resolvedType")
        public var resolvedType: Figma.VariableCreate.ResolvedType
        public var id: String?
        public var description: String?
        @Named("hiddenFromPublishing")
        public var hiddenFromPublishing: Bool?
        public var scopes: [Figma.VariableCreate.Scopes]?
        @Named("codeSyntax")
        public var codeSyntax: Figma.VariableCodeSyntax?

        public init(
            name: String,
            variableCollectionId: String,
            resolvedType: Figma.VariableCreate.ResolvedType,
            id: String? = nil,
            description: String? = nil,
            hiddenFromPublishing: Bool? = nil,
            scopes: [Figma.VariableCreate.Scopes]? = nil,
            codeSyntax: Figma.VariableCodeSyntax? = nil
        ) {
            self.name = name
            self.variableCollectionId = variableCollectionId
            self.resolvedType = resolvedType
            self.id = id
            self.description = description
            self.hiddenFromPublishing = hiddenFromPublishing
            self.scopes = scopes
            self.codeSyntax = codeSyntax
            self.action = .create
        }

        private init(
            action: Figma.VariableCreate.Action,
            name: String,
            variableCollectionId: String,
            resolvedType: Figma.VariableCreate.ResolvedType,
            id: String?,
            description: String?,
            hiddenFromPublishing: Bool?,
            scopes: [Figma.VariableCreate.Scopes]?,
            codeSyntax: Figma.VariableCodeSyntax?
        ) {
            self.action = action
            self.name = name
            self.variableCollectionId = variableCollectionId
            self.resolvedType = resolvedType
            self.id = id
            self.description = description
            self.hiddenFromPublishing = hiddenFromPublishing
            self.scopes = scopes
            self.codeSyntax = codeSyntax
        }
    }
}

extension Figma.VariableCreate.Action {
    public var description: String { rawValue }
}

extension Figma.VariableCreate.ResolvedType {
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

extension Figma.VariableCreate.Scopes {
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

extension Figma.VariableCreate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create = "CREATE"
    }
}

extension Figma.VariableCreate {
    public enum ResolvedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case float
        case string
        case color
        case other(String)
    }
}

extension Figma.VariableCreate {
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
