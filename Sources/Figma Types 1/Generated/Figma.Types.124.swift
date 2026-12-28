import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementStartEnd: Hashable, Sendable, JSON.Coded {
        @Named("nodeId")
        public var nodeId: String
        public var side: Figma.MeasurementStartEnd.Side

        public init(nodeId: String, side: Figma.MeasurementStartEnd.Side) {
            self.nodeId = nodeId
            self.side = side
        }
    }
}

extension Figma.MeasurementStartEnd.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOP": .top
            case "RIGHT": .right
            case "BOTTOM": .bottom
            case "LEFT": .left
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top: "TOP"
        case .right: "RIGHT"
        case .bottom: "BOTTOM"
        case .left: "LEFT"
        case .other(let value): value
        }
    }
}

extension Figma.MeasurementStartEnd {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top
        case right
        case bottom
        case left
        case other(String)
    }
}
