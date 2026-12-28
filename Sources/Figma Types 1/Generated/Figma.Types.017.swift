public import JSON

extension Figma {
    public enum VariableCollectionChange: Hashable, Sendable, JSON.Coded {
        indirect case variableCollectionCreate(Figma.VariableCollectionCreate)
        indirect case variableCollectionUpdate(Figma.VariableCollectionUpdate)
        indirect case variableCollectionDelete(Figma.VariableCollectionDelete)
        case other(JSON)
    }
}

extension Figma.VariableCollectionChange {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("CREATE") { return .variableCollectionCreate(try Figma.VariableCollectionCreate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("UPDATE") { return .variableCollectionUpdate(try Figma.VariableCollectionUpdate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("DELETE") { return .variableCollectionDelete(try Figma.VariableCollectionDelete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .variableCollectionCreate(let value): try Figma.VariableCollectionCreate.coder.json(value)
                case .variableCollectionUpdate(let value): try Figma.VariableCollectionUpdate.coder.json(value)
                case .variableCollectionDelete(let value): try Figma.VariableCollectionDelete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
