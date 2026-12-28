import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentPropertyDefinition: Hashable, Sendable, JSON.Coded {
        public var type: Figma.ComponentPropertyDefinition.TypeValue
        @Named("defaultValue")
        public var defaultValue: Figma.ComponentPropertyDefinition.DefaultValue
        @Named("variantOptions")
        public var variantOptions: [String]?
        @Named("preferredValues")
        public var preferredValues: [Figma.InstanceSwapPreferredValue]?
        @Named("slotSettings")
        public var slotSettings: Figma.SlotSettings?

        public init(
            type: Figma.ComponentPropertyDefinition.TypeValue,
            defaultValue: Figma.ComponentPropertyDefinition.DefaultValue,
            variantOptions: [String]? = nil,
            preferredValues: [Figma.InstanceSwapPreferredValue]? = nil,
            slotSettings: Figma.SlotSettings? = nil
        ) {
            self.type = type
            self.defaultValue = defaultValue
            self.variantOptions = variantOptions
            self.preferredValues = preferredValues
            self.slotSettings = slotSettings
        }
    }
}

extension Figma.ComponentPropertyDefinition.TypeValue {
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

extension Figma.ComponentPropertyDefinition.DefaultValue {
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

extension Figma.ComponentPropertyDefinition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case instanceSwap
        case text
        case variant
        case slot
        case other(String)
    }
}

extension Figma.ComponentPropertyDefinition {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case slotContentId(Figma.SlotContentId)
        case other(JSON)
    }
}
