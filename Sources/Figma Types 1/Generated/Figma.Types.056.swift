public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableAlias: Hashable, Sendable, JSON.Coded {
        public let type: Figma.VariableAlias.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .variableAlias
        }

        private init(type: Figma.VariableAlias.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Figma.VariableAlias.TypeValue {
    public var description: String { rawValue }
}

extension Figma.VariableAlias {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variableAlias = "VARIABLE_ALIAS"
    }
}
