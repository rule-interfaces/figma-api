public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Region: Hashable, Sendable, JSON.Coded {
        public var x: Double
        public var y: Double
        public var regionHeight: Double
        public var regionWidth: Double
        public var commentPinCorner: Figma.Region.CommentPinCorner?

        public init(x: Double, y: Double, regionHeight: Double, regionWidth: Double, commentPinCorner: Figma.Region.CommentPinCorner? = nil) {
            self.x = x
            self.y = y
            self.regionHeight = regionHeight
            self.regionWidth = regionWidth
            self.commentPinCorner = commentPinCorner
        }
    }
}

extension Figma.Region.CommentPinCorner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "top-left": .topLeft
            case "top-right": .topRight
            case "bottom-left": .bottomLeft
            case "bottom-right": .bottomRight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .topLeft: "top-left"
        case .topRight: "top-right"
        case .bottomLeft: "bottom-left"
        case .bottomRight: "bottom-right"
        case .other(let value): value
        }
    }
}

extension Figma.Region {
    public enum CommentPinCorner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case topLeft
        case topRight
        case bottomLeft
        case bottomRight
        case other(String)
    }
}
