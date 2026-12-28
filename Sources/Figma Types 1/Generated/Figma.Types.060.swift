import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableCollectionCreate: Hashable, Sendable, JSON.Coded {
        public let action: Figma.VariableCollectionCreate.Action
        public var name: String
        public var id: String?
        @Named("initialModeId")
        public var initialModeId: String?
        @Named("hiddenFromPublishing")
        public var hiddenFromPublishing: Bool?
        @Named("parentVariableCollectionId")
        public var parentVariableCollectionId: String?
        @Named("initialModeIdToParentModeIdMapping")
        public var initialModeIdToParentModeIdMapping: [String: String]?

        public init(
            name: String,
            id: String? = nil,
            initialModeId: String? = nil,
            hiddenFromPublishing: Bool? = nil,
            parentVariableCollectionId: String? = nil,
            initialModeIdToParentModeIdMapping: [String: String]? = nil
        ) {
            self.name = name
            self.id = id
            self.initialModeId = initialModeId
            self.hiddenFromPublishing = hiddenFromPublishing
            self.parentVariableCollectionId = parentVariableCollectionId
            self.initialModeIdToParentModeIdMapping = initialModeIdToParentModeIdMapping
            self.action = .create
        }

        private init(
            action: Figma.VariableCollectionCreate.Action,
            name: String,
            id: String?,
            initialModeId: String?,
            hiddenFromPublishing: Bool?,
            parentVariableCollectionId: String?,
            initialModeIdToParentModeIdMapping: [String: String]?
        ) {
            self.action = action
            self.name = name
            self.id = id
            self.initialModeId = initialModeId
            self.hiddenFromPublishing = hiddenFromPublishing
            self.parentVariableCollectionId = parentVariableCollectionId
            self.initialModeIdToParentModeIdMapping = initialModeIdToParentModeIdMapping
        }
    }
}

extension Figma.VariableCollectionCreate.Action {
    public var description: String { rawValue }
}

extension Figma.VariableCollectionCreate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create = "CREATE"
    }
}
