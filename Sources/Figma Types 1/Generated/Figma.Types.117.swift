import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    public enum Trigger: Hashable, Sendable, JSON.Coded {
        indirect case object(Figma.Trigger.Object)
        indirect case afterTimeoutTrigger(Figma.AfterTimeoutTrigger)
        indirect case delay(Figma.Trigger.Delay)
        indirect case onKeyDownTrigger(Figma.OnKeyDownTrigger)
        indirect case onMediaHitTrigger(Figma.OnMediaHitTrigger)
        indirect case onMediaEnd(Figma.Trigger.OnMediaEnd)
        case other(JSON)
    }
}

extension Figma.Trigger.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON_CLICK": .onClick
            case "ON_HOVER": .onHover
            case "ON_PRESS": .onPress
            case "ON_DRAG": .onDrag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onClick: "ON_CLICK"
        case .onHover: "ON_HOVER"
        case .onPress: "ON_PRESS"
        case .onDrag: "ON_DRAG"
        case .other(let value): value
        }
    }
}

extension Figma.Trigger.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onClick
        case onHover
        case onPress
        case onDrag
        case other(String)
    }
}

extension Figma.Trigger.Delay.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOUSE_ENTER": .mouseEnter
            case "MOUSE_LEAVE": .mouseLeave
            case "MOUSE_UP": .mouseUp
            case "MOUSE_DOWN": .mouseDown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mouseEnter: "MOUSE_ENTER"
        case .mouseLeave: "MOUSE_LEAVE"
        case .mouseUp: "MOUSE_UP"
        case .mouseDown: "MOUSE_DOWN"
        case .other(let value): value
        }
    }
}

extension Figma.Trigger.Delay {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mouseEnter
        case mouseLeave
        case mouseUp
        case mouseDown
        case other(String)
    }
}

extension Figma.Trigger.OnMediaEnd.TypeValue {
    public var description: String { rawValue }
}

extension Figma.Trigger.OnMediaEnd {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onMediaEnd = "ON_MEDIA_END"
    }
}

extension Figma.Trigger {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ON_KEY_DOWN") { return .onKeyDownTrigger(try Figma.OnKeyDownTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("AFTER_TIMEOUT") { return .afterTimeoutTrigger(try Figma.AfterTimeoutTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ON_MEDIA_HIT") { return .onMediaHitTrigger(try Figma.OnMediaHitTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ON_MEDIA_END") { return .onMediaEnd(try Figma.Trigger.OnMediaEnd.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type", "delay"]) { return .delay(try Figma.Trigger.Delay.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type"]) { return .object(try Figma.Trigger.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Figma.Trigger.Object.coder.json(value)
                case .afterTimeoutTrigger(let value): try Figma.AfterTimeoutTrigger.coder.json(value)
                case .delay(let value): try Figma.Trigger.Delay.coder.json(value)
                case .onKeyDownTrigger(let value): try Figma.OnKeyDownTrigger.coder.json(value)
                case .onMediaHitTrigger(let value): try Figma.OnMediaHitTrigger.coder.json(value)
                case .onMediaEnd(let value): try Figma.Trigger.OnMediaEnd.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Trigger.Object.TypeValue

        public init(type: Figma.Trigger.Object.TypeValue) {
            self.type = type
        }
    }
}

extension Figma.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delay: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Trigger.Delay.TypeValue
        public var delay: Double
        @Named("deprecatedVersion")
        public var deprecatedVersion: Bool?

        public init(type: Figma.Trigger.Delay.TypeValue, delay: Double, deprecatedVersion: Bool? = nil) {
            self.type = type
            self.delay = delay
            self.deprecatedVersion = deprecatedVersion
        }
    }
}

extension Figma.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnMediaEnd: Hashable, Sendable, JSON.Coded {
        public let type: Figma.Trigger.OnMediaEnd.TypeValue

        public init() {
            self.type = .onMediaEnd
        }

        private init(type: Figma.Trigger.OnMediaEnd.TypeValue) {
            self.type = type
        }
    }
}
