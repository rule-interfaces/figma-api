import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentProperty: Hashable, Sendable, JSON.Coded {
        public var type: Figma.ComponentProperty.TypeValue
        public var value: Figma.ComponentProperty.Value
        @Named("preferredValues")
        public var preferredValues: [Figma.InstanceSwapPreferredValue]?
        @Named("boundVariables")
        public var boundVariables: Figma.ComponentProperty.BoundVariables?

        public init(
            type: Figma.ComponentProperty.TypeValue,
            value: Figma.ComponentProperty.Value,
            preferredValues: [Figma.InstanceSwapPreferredValue]? = nil,
            boundVariables: Figma.ComponentProperty.BoundVariables? = nil
        ) {
            self.type = type
            self.value = value
            self.preferredValues = preferredValues
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.ComponentProperty.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOLEAN": .boolean
            case "INSTANCE_SWAP": .instanceSwap
            case "TEXT": .text
            case "VARIANT": .variant
            case "SLOT": .slot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "BOOLEAN"
        case .instanceSwap: "INSTANCE_SWAP"
        case .text: "TEXT"
        case .variant: "VARIANT"
        case .slot: "SLOT"
        case .other(let value): value
        }
    }
}

extension Figma.ComponentProperty.Value {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Figma.has(json, ["guid"]) { return .slotContentId(try Figma.SlotContentId.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .slotContentId(let value): try Figma.SlotContentId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.ComponentProperty {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case instanceSwap
        case text
        case variant
        case slot
        case other(String)
    }
}

extension Figma.ComponentProperty {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case slotContentId(Figma.SlotContentId)
        case other(JSON)
    }
}

extension Figma.ComponentProperty {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var value: Figma.VariableAlias?

        public init(value: Figma.VariableAlias? = nil) {
            self.value = value
        }
    }
}
