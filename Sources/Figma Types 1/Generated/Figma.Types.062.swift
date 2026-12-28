public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableCollectionDelete: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableCollectionDelete.Action
        public var id: String

        public init(id: String) {
            self.id = id
            self.action = .delete
        }

        private init(action: Figma.VariableCollectionDelete.Action, id: String) {
            self.action = action
            self.id = id
        }
    }
}

extension Figma.VariableCollectionDelete.Action {
    public var description: String { rawValue }
}

extension Figma.VariableCollectionDelete {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete = "DELETE"
    }
}
