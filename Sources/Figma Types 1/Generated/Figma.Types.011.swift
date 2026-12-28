public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishedComponentSet: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var fileKey: String
        public var nodeId: String
        public var name: String
        public var description: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Figma.User
        public var thumbnailUrl: String?
        public var containingFrame: Figma.FrameInfo?

        public init(
            key: String,
            fileKey: String,
            nodeId: String,
            name: String,
            description: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Figma.User,
            thumbnailUrl: String? = nil,
            containingFrame: Figma.FrameInfo? = nil
        ) {
            self.key = key
            self.fileKey = fileKey
            self.nodeId = nodeId
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.user = user
            self.thumbnailUrl = thumbnailUrl
            self.containingFrame = containingFrame
        }
    }
}
