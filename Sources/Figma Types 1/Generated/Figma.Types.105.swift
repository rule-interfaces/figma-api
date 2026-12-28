import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Measurement: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var start: Figma.MeasurementStartEnd
        public var end: Figma.MeasurementStartEnd
        public var offset: Figma.Measurement.Offset
        @Named("freeText")
        public var freeText: String?

        public init(id: String, start: Figma.MeasurementStartEnd, end: Figma.MeasurementStartEnd, offset: Figma.Measurement.Offset, freeText: String? = nil) {
            self.id = id
            self.start = start
            self.end = end
            self.offset = offset
            self.freeText = freeText
        }
    }
}

extension Figma.Measurement.Offset {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("INNER") { return .measurementOffsetInner(try Figma.MeasurementOffsetInner.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OUTER") { return .measurementOffsetOuter(try Figma.MeasurementOffsetOuter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .measurementOffsetInner(let value): try Figma.MeasurementOffsetInner.coder.json(value)
                case .measurementOffsetOuter(let value): try Figma.MeasurementOffsetOuter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.Measurement {
    public enum Offset: Hashable, Sendable, JSON.Coded {
        indirect case measurementOffsetInner(Figma.MeasurementOffsetInner)
        indirect case measurementOffsetOuter(Figma.MeasurementOffsetOuter)
        case other(JSON)
    }
}
