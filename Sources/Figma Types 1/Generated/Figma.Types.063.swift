import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableModeCreate: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableModeCreate.Action
        public var name: String
        @Named("variableCollectionId")
        public var variableCollectionId: String
        public var id: String?

        public init(name: String, variableCollectionId: String, id: String? = nil) {
            self.name = name
            self.variableCollectionId = variableCollectionId
            self.id = id
            self.action = .create
        }

        private init(action: Figma.VariableModeCreate.Action, name: String, variableCollectionId: String, id: String?) {
            self.action = action
            self.name = name
            self.variableCollectionId = variableCollectionId
            self.id = id
        }
    }
}

extension Figma.VariableModeCreate.Action {
    public var description: String { rawValue }
}

extension Figma.VariableModeCreate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create = "CREATE"
    }
}
