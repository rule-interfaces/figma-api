public import JSON

extension Figma {
    public enum Transition: Hashable, Sendable, JSON.Coded {
        indirect case simpleTransition(Figma.SimpleTransition)
        indirect case directionalTransition(Figma.DirectionalTransition)
        case other(JSON)
    }
}

extension Figma.Transition {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["type", "direction", "duration", "easing"]) { return .directionalTransition(try Figma.DirectionalTransition.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type", "duration", "easing"]) { return .simpleTransition(try Figma.SimpleTransition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleTransition(let value): try Figma.SimpleTransition.coder.json(value)
                case .directionalTransition(let value): try Figma.DirectionalTransition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
