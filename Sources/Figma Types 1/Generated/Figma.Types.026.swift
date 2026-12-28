public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInformation: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var resourceId: String
        public var resourceType: Figma.PaymentInformation.ResourceType
        public var paymentStatus: Figma.PaymentStatus
        public var dateOfPurchase: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            userId: String,
            resourceId: String,
            resourceType: Figma.PaymentInformation.ResourceType,
            paymentStatus: Figma.PaymentStatus,
            dateOfPurchase: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.userId = userId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.paymentStatus = paymentStatus
            self.dateOfPurchase = dateOfPurchase
        }
    }
}

extension Figma.PaymentInformation.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLUGIN": .plugin
            case "WIDGET": .widget
            case "COMMUNITY_FILE": .communityFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plugin: "PLUGIN"
        case .widget: "WIDGET"
        case .communityFile: "COMMUNITY_FILE"
        case .other(let value): value
        }
    }
}

extension Figma.PaymentInformation {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plugin
        case widget
        case communityFile
        case other(String)
    }
}
