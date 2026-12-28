public import JSON

extension Figma {
    public enum VariableModeChange: Hashable, Sendable, JSON.Coded {
        indirect case variableModeCreate(Figma.VariableModeCreate)
        indirect case variableModeUpdate(Figma.VariableModeUpdate)
        indirect case variableModeDelete(Figma.VariableModeDelete)
        case other(JSON)
    }
}

extension Figma.VariableModeChange {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("CREATE") { return .variableModeCreate(try Figma.VariableModeCreate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("UPDATE") { return .variableModeUpdate(try Figma.VariableModeUpdate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("DELETE") { return .variableModeDelete(try Figma.VariableModeDelete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variableModeCreate(let value): try Figma.VariableModeCreate.coder.json(value)
                case .variableModeUpdate(let value): try Figma.VariableModeUpdate.coder.json(value)
                case .variableModeDelete(let value): try Figma.VariableModeDelete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
