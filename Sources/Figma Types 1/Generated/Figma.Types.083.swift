public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookRequestInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var endpoint: String
        public var payload: JSON
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, endpoint: String, payload: JSON, sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.endpoint = endpoint
            self.payload = payload
            self.sentAt = sentAt
        }
    }
}
