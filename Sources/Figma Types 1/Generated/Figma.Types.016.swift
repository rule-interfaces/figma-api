public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishedVariableCollection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscribedId: String
        public var name: String
        public var key: String
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, subscribedId: String, name: String, key: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.subscribedId = subscribedId
            self.name = name
            self.key = key
            self.updatedAt = updatedAt
        }
    }
}
