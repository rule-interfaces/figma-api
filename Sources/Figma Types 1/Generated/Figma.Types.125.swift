public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementOffsetInner: Hashable, Sendable, JSON.Coded {
        public let type: Figma.MeasurementOffsetInner.TypeValue
        public var relative: Double

        public init(relative: Double) {
            self.relative = relative
            self.type = .inner
        }

        private init(type: Figma.MeasurementOffsetInner.TypeValue, relative: Double) {
            self.type = type
            self.relative = relative
        }
    }
}

extension Figma.MeasurementOffsetInner.TypeValue {
    public var description: String { rawValue }
}

extension Figma.MeasurementOffsetInner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inner = "INNER"
    }
}
