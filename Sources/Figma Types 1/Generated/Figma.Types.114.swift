public import JSON

extension Figma {
    public enum BlurEffect: Hashable, Sendable, JSON.Coded {
        indirect case normalBlurEffect(Figma.NormalBlurEffect)
        indirect case progressiveBlurEffect(Figma.ProgressiveBlurEffect)
        case other(JSON)
    }
}

extension Figma.BlurEffect {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["blurType"] == .string("PROGRESSIVE") { return .progressiveBlurEffect(try Figma.ProgressiveBlurEffect.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type", "visible", "radius"]) { return .normalBlurEffect(try Figma.NormalBlurEffect.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .normalBlurEffect(let value): try Figma.NormalBlurEffect.coder.json(value)
                case .progressiveBlurEffect(let value): try Figma.ProgressiveBlurEffect.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
