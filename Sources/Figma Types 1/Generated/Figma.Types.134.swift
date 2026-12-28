public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterTimeoutTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Figma.AfterTimeoutTrigger.TypeValue
        public var timeout: Double

        public init(timeout: Double) {
            self.timeout = timeout
            self.type = .afterTimeout
        }

        private init(type: Figma.AfterTimeoutTrigger.TypeValue, timeout: Double) {
            self.type = type
            self.timeout = timeout
        }
    }
}

extension Figma.AfterTimeoutTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Figma.AfterTimeoutTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case afterTimeout = "AFTER_TIMEOUT"
    }
}
