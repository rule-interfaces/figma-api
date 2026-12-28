public import JSON

extension Figma {
    public enum Effect: Hashable, Sendable, JSON.Coded {
        indirect case dropShadowEffect(Figma.DropShadowEffect)
        indirect case innerShadowEffect(Figma.InnerShadowEffect)
        indirect case blurEffect(Figma.BlurEffect)
        indirect case textureEffect(Figma.TextureEffect)
        indirect case noiseEffect(Figma.NoiseEffect)
        case other(JSON)
    }
}

extension Figma.Effect {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("DROP_SHADOW") { return .dropShadowEffect(try Figma.DropShadowEffect.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TEXTURE") { return .textureEffect(try Figma.TextureEffect.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("INNER_SHADOW") { return .innerShadowEffect(try Figma.InnerShadowEffect.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .blurEffect(try Figma.BlurEffect.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .noiseEffect(try Figma.NoiseEffect.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dropShadowEffect(let value): try Figma.DropShadowEffect.coder.json(value)
                case .innerShadowEffect(let value): try Figma.InnerShadowEffect.coder.json(value)
                case .blurEffect(let value): try Figma.BlurEffect.coder.json(value)
                case .textureEffect(let value): try Figma.TextureEffect.coder.json(value)
                case .noiseEffect(let value): try Figma.NoiseEffect.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
