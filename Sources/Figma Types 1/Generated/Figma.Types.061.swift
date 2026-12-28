import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableCollectionUpdate: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableCollectionUpdate.Action
        public var id: String
        public var name: String?
        @Named("hiddenFromPublishing")
        public var hiddenFromPublishing: Bool?

        public init(id: String, name: String? = nil, hiddenFromPublishing: Bool? = nil) {
            self.id = id
            self.name = name
            self.hiddenFromPublishing = hiddenFromPublishing
            self.action = .update
        }

        private init(action: Figma.VariableCollectionUpdate.Action, id: String, name: String?, hiddenFromPublishing: Bool?) {
            self.action = action
            self.id = id
            self.name = name
            self.hiddenFromPublishing = hiddenFromPublishing
        }
    }
}

extension Figma.VariableCollectionUpdate.Action {
    public var description: String { rawValue }
}

extension Figma.VariableCollectionUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update = "UPDATE"
    }
}
