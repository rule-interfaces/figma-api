import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowStartingPoint: Hashable, Sendable, JSON.Coded {
        @Named("nodeId")
        public var nodeId: String
        public var name: String

        public init(nodeId: String, name: String) {
            self.nodeId = nodeId
            self.name = name
        }
    }
}
