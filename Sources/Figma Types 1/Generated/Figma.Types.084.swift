public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookResponseInfo: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(status: String, receivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.status = status
            self.receivedAt = receivedAt
        }
    }
}
