public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementOffsetOuter: Hashable, Sendable, JSON.Coded {
        public let type: Figma.MeasurementOffsetOuter.TypeValue
        public var fixed: Double

        public init(fixed: Double) {
            self.fixed = fixed
            self.type = .outer
        }

        private init(type: Figma.MeasurementOffsetOuter.TypeValue, fixed: Double) {
            self.type = type
            self.fixed = fixed
        }
    }
}

extension Figma.MeasurementOffsetOuter.TypeValue {
    public var description: String { rawValue }
}

extension Figma.MeasurementOffsetOuter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outer = "OUTER"
    }
}
