import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetVariableAction: Hashable, Sendable, JSON.Coded {
        public let type: Figma.SetVariableAction.TypeValue
        @Named("variableId")
        public var variableId: String?
        @Named("variableValue")
        public var variableValue: Figma.VariableData?

        public init(variableId: String? = nil, variableValue: Figma.VariableData? = nil) {
            self.variableId = variableId
            self.variableValue = variableValue
            self.type = .setVariable
        }

        private init(type: Figma.SetVariableAction.TypeValue, variableId: String?, variableValue: Figma.VariableData?) {
            self.type = type
            self.variableId = variableId
            self.variableValue = variableValue
        }
    }
}

extension Figma.SetVariableAction.TypeValue {
    public var description: String { rawValue }
}

extension Figma.SetVariableAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setVariable = "SET_VARIABLE"
    }
}
