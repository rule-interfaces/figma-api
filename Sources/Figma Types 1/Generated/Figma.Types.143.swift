import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableData: Hashable, Sendable, JSON.Coded {
        public var type: Figma.VariableData.TypeValue?
        @Named("resolvedType")
        public var resolvedType: Figma.VariableData.ResolvedType?
        public var value: Figma.VariableData.Value?

        public init(type: Figma.VariableData.TypeValue? = nil, resolvedType: Figma.VariableData.ResolvedType? = nil, value: Figma.VariableData.Value? = nil) {
            self.type = type
            self.resolvedType = resolvedType
            self.value = value
        }
    }
}

extension Figma.VariableData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOLEAN": .boolean
            case "FLOAT": .float
            case "STRING": .string
            case "COLOR": .color
            case "VARIABLE_ALIAS": .variableAlias
            case "EXPRESSION": .expression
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
        case .variableAlias: "VARIABLE_ALIAS"
        case .expression: "EXPRESSION"
        case .other(let value): value
        }
    }
}

extension Figma.VariableData.ResolvedType {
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

extension Figma.VariableData.Value {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("VARIABLE_ALIAS") { return .variableAlias(try Figma.VariableAlias.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b", "a"]) { return .rgba(try Figma.RGBA.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b"]) { return .rgb(try Figma.RGB.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["expressionFunction", "expressionArguments"]) { return .expression(try Figma.Expression.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .rgb(let value): try Figma.RGB.coder.json(value)
                case .rgba(let value): try Figma.RGBA.coder.json(value)
                case .variableAlias(let value): try Figma.VariableAlias.coder.json(value)
                case .expression(let value): try Figma.Expression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.VariableData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case float
        case string
        case color
        case variableAlias
        case expression
        case other(String)
    }
}

extension Figma.VariableData {
    public enum ResolvedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case float
        case string
        case color
        case other(String)
    }
}

extension Figma.VariableData {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case text(String)
        indirect case rgb(Figma.RGB)
        indirect case rgba(Figma.RGBA)
        indirect case variableAlias(Figma.VariableAlias)
        indirect case expression(Figma.Expression)
        case other(JSON)
    }
}
