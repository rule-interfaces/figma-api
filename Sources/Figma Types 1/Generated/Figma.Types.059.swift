public import JSON

extension Figma {
    public enum VariableValue: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case text(String)
        indirect case rgb(Figma.RGB)
        indirect case rgba(Figma.RGBA)
        indirect case variableAlias(Figma.VariableAlias)
        indirect case any(Figma.VariableComposedColor)
        case other(JSON)
    }
}

extension Figma.VariableValue {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("VARIABLE_ALIAS") { return .variableAlias(try Figma.VariableAlias.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b", "a"]) { return .rgba(try Figma.RGBA.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b"]) { return .rgb(try Figma.RGB.coder.parse(json: json)) }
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
                case .rgb(let value): try Figma.RGB.coder.json(value)
                case .rgba(let value): try Figma.RGBA.coder.json(value)
                case .variableAlias(let value): try Figma.VariableAlias.coder.json(value)
                case .any(let value): try Figma.VariableComposedColor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
