public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var handle: String
        public var imgUrl: String

        public init(id: String, handle: String, imgUrl: String) {
            self.id = id
            self.handle = handle
            self.imgUrl = imgUrl
        }
    }
}

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Figma.User
        public var label: String?
        public var description: String?
        public var thumbnailUrl: String?

        public init(id: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: Figma.User, label: String? = nil, description: String? = nil, thumbnailUrl: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.user = user
            self.label = label
            self.description = description
            self.thumbnailUrl = thumbnailUrl
        }
    }
}
