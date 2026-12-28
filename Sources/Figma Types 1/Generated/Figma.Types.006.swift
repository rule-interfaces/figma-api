public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var clientMeta: Figma.Comment.ClientMeta
        public var fileKey: String
        public var user: Figma.User
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var message: String
        public var reactions: [Figma.Reaction]
        public var parentId: String?
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orderId: String?

        public init(
            id: String,
            clientMeta: Figma.Comment.ClientMeta,
            fileKey: String,
            user: Figma.User,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            message: String,
            reactions: [Figma.Reaction],
            parentId: String? = nil,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orderId: String? = nil
        ) {
            self.id = id
            self.clientMeta = clientMeta
            self.fileKey = fileKey
            self.user = user
            self.createdAt = createdAt
            self.message = message
            self.reactions = reactions
            self.parentId = parentId
            self.resolvedAt = resolvedAt
            self.orderId = orderId
        }
    }
}

extension Figma.Comment.ClientMeta {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["x", "y", "region_height", "region_width"]) { return .region(try Figma.Region.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["node_id", "node_offset", "region_height", "region_width"]) { return .frameOffsetRegion(try Figma.FrameOffsetRegion.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["x", "y"]) { return .vector(try Figma.Vector.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["node_id", "node_offset"]) { return .frameOffset(try Figma.FrameOffset.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vector(let value): try Figma.Vector.coder.json(value)
                case .frameOffset(let value): try Figma.FrameOffset.coder.json(value)
                case .region(let value): try Figma.Region.coder.json(value)
                case .frameOffsetRegion(let value): try Figma.FrameOffsetRegion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.Comment {
    public enum ClientMeta: Hashable, Sendable, JSON.Coded {
        indirect case vector(Figma.Vector)
        indirect case frameOffset(Figma.FrameOffset)
        indirect case region(Figma.Region)
        indirect case frameOffsetRegion(Figma.FrameOffsetRegion)
        case other(JSON)
    }
}
