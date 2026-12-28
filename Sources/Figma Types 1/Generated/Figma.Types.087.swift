public import JSON

extension Figma {
    public enum Paint: Hashable, Sendable, JSON.Coded {
        indirect case solidPaint(Figma.SolidPaint)
        indirect case gradientPaint(Figma.GradientPaint)
        indirect case imagePaint(Figma.ImagePaint)
        indirect case patternPaint(Figma.PatternPaint)
        case other(JSON)
    }
}

extension Figma.Paint {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("PATTERN") { return .patternPaint(try Figma.PatternPaint.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IMAGE") { return .imagePaint(try Figma.ImagePaint.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SOLID") { return .solidPaint(try Figma.SolidPaint.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type", "gradientHandlePositions", "gradientStops", "blendMode"]) { return .gradientPaint(try Figma.GradientPaint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .solidPaint(let value): try Figma.SolidPaint.coder.json(value)
                case .gradientPaint(let value): try Figma.GradientPaint.coder.json(value)
                case .imagePaint(let value): try Figma.ImagePaint.coder.json(value)
                case .patternPaint(let value): try Figma.PatternPaint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
