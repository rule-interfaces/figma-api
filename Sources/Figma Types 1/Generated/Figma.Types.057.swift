public import JSON
public import JSON_Macros

extension Figma {
    public enum VariableComposedColor: Hashable, Sendable, JSON.Coded {
        indirect case object(Figma.VariableComposedColor.Object)
        indirect case object2(Figma.VariableComposedColor.Object2)
        case other(JSON)
    }
}

extension Figma.VariableComposedColor.Object.Color {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["r", "g", "b", "a"]) { return .rgba(try Figma.RGBA.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["r", "g", "b"]) { return .rgb(try Figma.RGB.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rgb(let value): try Figma.RGB.coder.json(value)
                case .rgba(let value): try Figma.RGBA.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.VariableComposedColor.Object {
    public enum Color: Hashable, Sendable, JSON.Coded {
        indirect case rgb(Figma.RGB)
        indirect case rgba(Figma.RGBA)
        case other(JSON)
    }
}

extension Figma.VariableComposedColor.Object2.Opacity {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("VARIABLE_ALIAS") { return .variableAlias(try Figma.VariableAlias.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .variableAlias(let value): try Figma.VariableAlias.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.VariableComposedColor.Object2 {
    public enum Opacity: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case variableAlias(Figma.VariableAlias)
        case other(JSON)
    }
}

extension Figma.VariableComposedColor {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["color", "opacity"]) {
                    do throws(JSON.Error) {
                        return .object(try Figma.VariableComposedColor.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Figma.has(json, ["color", "opacity"]) { return .object2(try Figma.VariableComposedColor.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Figma.VariableComposedColor.Object.coder.json(value)
                case .object2(let value): try Figma.VariableComposedColor.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.VariableComposedColor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var color: Figma.VariableComposedColor.Object.Color
        public var opacity: Figma.VariableAlias

        public init(color: Figma.VariableComposedColor.Object.Color, opacity: Figma.VariableAlias) {
            self.color = color
            self.opacity = opacity
        }
    }
}

extension Figma.VariableComposedColor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var color: Figma.VariableAlias
        public var opacity: Figma.VariableComposedColor.Object2.Opacity

        public init(color: Figma.VariableAlias, opacity: Figma.VariableComposedColor.Object2.Opacity) {
            self.color = color
            self.opacity = opacity
        }
    }
}
