public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookRequest: Hashable, Sendable, JSON.Coded {
        public var webhookId: String
        public var requestInfo: Figma.WebhookRequestInfo
        public var responseInfo: Figma.WebhookResponseInfo?
        public var errorMsg: String?

        public init(webhookId: String, requestInfo: Figma.WebhookRequestInfo, responseInfo: Figma.WebhookResponseInfo? = nil, errorMsg: String? = nil) {
            self.webhookId = webhookId
            self.requestInfo = requestInfo
            self.responseInfo = responseInfo
            self.errorMsg = errorMsg
        }
    }
}
