import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableModeUpdate: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableModeUpdate.Action
        public var id: String
        @Named("variableCollectionId")
        public var variableCollectionId: String
        public var name: String?

        public init(id: String, variableCollectionId: String, name: String? = nil) {
            self.id = id
            self.variableCollectionId = variableCollectionId
            self.name = name
            self.action = .update
        }

        private init(action: Figma.VariableModeUpdate.Action, id: String, variableCollectionId: String, name: String?) {
            self.action = action
            self.id = id
            self.variableCollectionId = variableCollectionId
            self.name = name
        }
    }
}

extension Figma.VariableModeUpdate.Action {
    public var description: String { rawValue }
}

extension Figma.VariableModeUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update = "UPDATE"
    }
}
