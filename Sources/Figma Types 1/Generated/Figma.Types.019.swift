public import JSON

extension Figma {
    public enum VariableChange: Hashable, Sendable, JSON.Coded {
        indirect case variableCreate(Figma.VariableCreate)
        indirect case variableUpdate(Figma.VariableUpdate)
        indirect case variableDelete(Figma.VariableDelete)
        case other(JSON)
    }
}

extension Figma.VariableChange {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("CREATE") { return .variableCreate(try Figma.VariableCreate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("UPDATE") { return .variableUpdate(try Figma.VariableUpdate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("DELETE") { return .variableDelete(try Figma.VariableDelete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variableCreate(let value): try Figma.VariableCreate.coder.json(value)
                case .variableUpdate(let value): try Figma.VariableUpdate.coder.json(value)
                case .variableDelete(let value): try Figma.VariableDelete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
