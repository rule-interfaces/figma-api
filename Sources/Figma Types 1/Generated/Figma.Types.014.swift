import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalVariableCollection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var key: String
        public var modes: [Figma.LocalVariableCollection.Modes]
        @Named("defaultModeId")
        public var defaultModeId: String
        public var remote: Bool
        @Named("hiddenFromPublishing")
        public var hiddenFromPublishing: Bool
        @Named("variableIds")
        public var variableIds: [String]
        @Named("isExtension")
        public var isExtension: Bool?
        @Named("parentVariableCollectionId")
        public var parentVariableCollectionId: String?
        @Named("rootVariableCollectionId")
        public var rootVariableCollectionId: String?
        @Named("variableOverrides")
        public var variableOverrides: [String: [String: Figma.VariableValue?]]?

        public init(
            id: String,
            name: String,
            key: String,
            modes: [Figma.LocalVariableCollection.Modes],
            defaultModeId: String,
            remote: Bool,
            hiddenFromPublishing: Bool,
            variableIds: [String],
            isExtension: Bool? = nil,
            parentVariableCollectionId: String? = nil,
            rootVariableCollectionId: String? = nil,
            variableOverrides: [String: [String: Figma.VariableValue?]]? = nil
        ) {
            self.id = id
            self.name = name
            self.key = key
            self.modes = modes
            self.defaultModeId = defaultModeId
            self.remote = remote
            self.hiddenFromPublishing = hiddenFromPublishing
            self.variableIds = variableIds
            self.isExtension = isExtension
            self.parentVariableCollectionId = parentVariableCollectionId
            self.rootVariableCollectionId = rootVariableCollectionId
            self.variableOverrides = variableOverrides
        }
    }
}

extension Figma.LocalVariableCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modes: Hashable, Sendable, JSON.Coded {
        @Named("modeId")
        public var modeId: String
        public var name: String
        @Named("parentModeId")
        public var parentModeId: String?

        public init(modeId: String, name: String, parentModeId: String? = nil) {
            self.modeId = modeId
            self.name = name
            self.parentModeId = parentModeId
        }
    }
}
