import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnKeyDownTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Figma.OnKeyDownTrigger.TypeValue
        public var device: Figma.OnKeyDownTrigger.Device
        @Named("keyCodes")
        public var keyCodes: [Double]

        public init(device: Figma.OnKeyDownTrigger.Device, keyCodes: [Double]) {
            self.device = device
            self.keyCodes = keyCodes
            self.type = .onKeyDown
        }

        private init(type: Figma.OnKeyDownTrigger.TypeValue, device: Figma.OnKeyDownTrigger.Device, keyCodes: [Double]) {
            self.type = type
            self.device = device
            self.keyCodes = keyCodes
        }
    }
}

extension Figma.OnKeyDownTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Figma.OnKeyDownTrigger.Device {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYBOARD": .keyboard
            case "XBOX_ONE": .xboxOne
            case "PS4": .ps4
            case "SWITCH_PRO": .switchPro
            case "UNKNOWN_CONTROLLER": .unknownController
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyboard: "KEYBOARD"
        case .xboxOne: "XBOX_ONE"
        case .ps4: "PS4"
        case .switchPro: "SWITCH_PRO"
        case .unknownController: "UNKNOWN_CONTROLLER"
        case .other(let value): value
        }
    }
}

extension Figma.OnKeyDownTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onKeyDown = "ON_KEY_DOWN"
    }
}

extension Figma.OnKeyDownTrigger {
    public enum Device: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyboard
        case xboxOne
        case ps4
        case switchPro
        case unknownController
        case other(String)
    }
}
