import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableModeValue: Hashable, Sendable, JSON.Coded {
        @Named("variableId")
        public var variableId: String
        @Named("modeId")
        public var modeId: String
        public var value: Figma.VariableValue?

        public init(variableId: String, modeId: String, value: Figma.VariableValue? = nil) {
            self.variableId = variableId
            self.modeId = modeId
            self.value = value
        }
    }
}

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var url: String
        public var fileKey: String
        public var nodeId: String

        public init(id: String, name: String, url: String, fileKey: String, nodeId: String) {
            self.id = id
            self.name = name
            self.url = url
            self.fileKey = fileKey
            self.nodeId = nodeId
        }
    }
}
