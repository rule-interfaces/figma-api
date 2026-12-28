import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hyperlink: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Hyperlink.TypeValue
        public var url: String?
        @Named("nodeID")
        public var nodeId: String?

        public init(type: Figma.Hyperlink.TypeValue, url: String? = nil, nodeId: String? = nil) {
            self.type = type
            self.url = url
            self.nodeId = nodeId
        }
    }
}

extension Figma.Hyperlink.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "NODE": .node
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .node: "NODE"
        case .other(let value): value
        }
    }
}

extension Figma.Hyperlink {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case node
        case other(String)
    }
}
