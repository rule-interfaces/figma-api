import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetVariableModeAction: Hashable, Sendable, JSON.Coded {
        public let type: Figma.SetVariableModeAction.TypeValue
        @Named("variableCollectionId")
        public var variableCollectionId: String?
        @Named("variableModeId")
        public var variableModeId: String?

        public init(variableCollectionId: String? = nil, variableModeId: String? = nil) {
            self.variableCollectionId = variableCollectionId
            self.variableModeId = variableModeId
            self.type = .setVariableMode
        }

        private init(type: Figma.SetVariableModeAction.TypeValue, variableCollectionId: String?, variableModeId: String?) {
            self.type = type
            self.variableCollectionId = variableCollectionId
            self.variableModeId = variableModeId
        }
    }
}

extension Figma.SetVariableModeAction.TypeValue {
    public var description: String { rawValue }
}

extension Figma.SetVariableModeAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setVariableMode = "SET_VARIABLE_MODE"
    }
}
