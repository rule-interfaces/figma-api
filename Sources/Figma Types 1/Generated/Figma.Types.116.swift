public import JSON

extension Figma {
    public enum NoiseEffect: Hashable, Sendable, JSON.Coded {
        indirect case monotoneNoiseEffect(Figma.MonotoneNoiseEffect)
        indirect case multitoneNoiseEffect(Figma.MultitoneNoiseEffect)
        indirect case duotoneNoiseEffect(Figma.DuotoneNoiseEffect)
        case other(JSON)
    }
}

extension Figma.NoiseEffect {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["noiseType"] == .string("MULTITONE") && json["type"] == .string("NOISE") {
                    return .multitoneNoiseEffect(try Figma.MultitoneNoiseEffect.coder.parse(json: json))
                }
                if json.isObject && json["noiseType"] == .string("DUOTONE") && json["type"] == .string("NOISE") { return .duotoneNoiseEffect(try Figma.DuotoneNoiseEffect.coder.parse(json: json)) }
                if json.isObject && json["noiseType"] == .string("MONOTONE") && json["type"] == .string("NOISE") { return .monotoneNoiseEffect(try Figma.MonotoneNoiseEffect.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monotoneNoiseEffect(let value): try Figma.MonotoneNoiseEffect.coder.json(value)
                case .multitoneNoiseEffect(let value): try Figma.MultitoneNoiseEffect.coder.json(value)
                case .duotoneNoiseEffect(let value): try Figma.DuotoneNoiseEffect.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
