public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentStatus: Hashable, Sendable, JSON.Coded {
        public var type: Figma.PaymentStatus.TypeValue?

        public init(type: Figma.PaymentStatus.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Figma.PaymentStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNPAID": .unpaid
            case "PAID": .paid
            case "TRIAL": .trial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unpaid: "UNPAID"
        case .paid: "PAID"
        case .trial: "TRIAL"
        case .other(let value): value
        }
    }
}

extension Figma.PaymentStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unpaid
        case paid
        case trial
        case other(String)
    }
}
