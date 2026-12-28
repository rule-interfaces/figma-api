public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vector: Hashable, Sendable, JSON.Coded {
        public var x: Double
        public var y: Double

        public init(x: Double, y: Double) {
            self.x = x
            self.y = y
        }
    }
}

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrameOffset: Hashable, Sendable, JSON.Coded {
        public var nodeId: String
        public var nodeOffset: Figma.Vector

        public init(nodeId: String, nodeOffset: Figma.Vector) {
            self.nodeId = nodeId
            self.nodeOffset = nodeOffset
        }
    }
}
