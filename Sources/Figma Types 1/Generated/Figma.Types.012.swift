public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishedStyle: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var fileKey: String
        public var nodeId: String
        public var styleType: Figma.PublishedStyle.StyleType
        public var name: String
        public var description: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Figma.User
        public var sortPosition: String
        public var thumbnailUrl: String?

        public init(
            key: String,
            fileKey: String,
            nodeId: String,
            styleType: Figma.PublishedStyle.StyleType,
            name: String,
            description: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Figma.User,
            sortPosition: String,
            thumbnailUrl: String? = nil
        ) {
            self.key = key
            self.fileKey = fileKey
            self.nodeId = nodeId
            self.styleType = styleType
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.user = user
            self.sortPosition = sortPosition
            self.thumbnailUrl = thumbnailUrl
        }
    }
}

extension Figma.PublishedStyle.StyleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILL": .fill
            case "TEXT": .text
            case "EFFECT": .effect
            case "GRID": .grid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "FILL"
        case .text: "TEXT"
        case .effect: "EFFECT"
        case .grid: "GRID"
        case .other(let value): value
        }
    }
}

extension Figma.PublishedStyle {
    public enum StyleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case text
        case effect
        case grid
        case other(String)
    }
}
