public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsePagination: Hashable, Sendable, JSON.Coded {
        public var prevPage: String?
        public var nextPage: String?

        public init(prevPage: String? = nil, nextPage: String? = nil) {
            self.prevPage = prevPage
            self.nextPage = nextPage
        }
    }
}

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reaction: Hashable, Sendable, JSON.Coded {
        public var user: Figma.User
        public var emoji: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(user: Figma.User, emoji: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.user = user
            self.emoji = emoji
            self.createdAt = createdAt
        }
    }
}
