public import JSON
public import JSON_Macros

extension Figma {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case object(Figma.Action.Object)
        indirect case openUrlAction(Figma.OpenURLAction)
        indirect case updateMediaRuntimeAction(Figma.UpdateMediaRuntimeAction)
        indirect case setVariableAction(Figma.SetVariableAction)
        indirect case setVariableModeAction(Figma.SetVariableModeAction)
        indirect case conditionalAction(Figma.ConditionalAction)
        indirect case nodeAction(Figma.NodeAction)
        case other(JSON)
    }
}

extension Figma.Action.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BACK": .back
            case "CLOSE": .close
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .back: "BACK"
        case .close: "CLOSE"
        case .other(let value): value
        }
    }
}

extension Figma.Action.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case back
        case close
        case other(String)
    }
}

extension Figma.Action {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("SET_VARIABLE_MODE") { return .setVariableModeAction(try Figma.SetVariableModeAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("URL") { return .openUrlAction(try Figma.OpenURLAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CONDITIONAL") { return .conditionalAction(try Figma.ConditionalAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("NODE") { return .nodeAction(try Figma.NodeAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SET_VARIABLE") { return .setVariableAction(try Figma.SetVariableAction.coder.parse(json: json)) }
                if json.isObject && Figma.has(json, ["type"]) { return .object(try Figma.Action.Object.coder.parse(json: json)) }
                if json.isObject { return .updateMediaRuntimeAction(try Figma.UpdateMediaRuntimeAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Figma.Action.Object.coder.json(value)
                case .openUrlAction(let value): try Figma.OpenURLAction.coder.json(value)
                case .updateMediaRuntimeAction(let value): try Figma.UpdateMediaRuntimeAction.coder.json(value)
                case .setVariableAction(let value): try Figma.SetVariableAction.coder.json(value)
                case .setVariableModeAction(let value): try Figma.SetVariableModeAction.coder.json(value)
                case .conditionalAction(let value): try Figma.ConditionalAction.coder.json(value)
                case .nodeAction(let value): try Figma.NodeAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: Figma.Action.Object.TypeValue

        public init(type: Figma.Action.Object.TypeValue) {
            self.type = type
        }
    }
}
