import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrototypeDevice: Hashable, Sendable, JSON.Coded {
        public var type: Figma.PrototypeDevice.TypeValue
        public var rotation: Figma.PrototypeDevice.Rotation
        public var size: Figma.Size?
        @Named("presetIdentifier")
        public var presetIdentifier: String?

        public init(type: Figma.PrototypeDevice.TypeValue, rotation: Figma.PrototypeDevice.Rotation, size: Figma.Size? = nil, presetIdentifier: String? = nil) {
            self.type = type
            self.rotation = rotation
            self.size = size
            self.presetIdentifier = presetIdentifier
        }
    }
}

extension Figma.PrototypeDevice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "PRESET": .preset
            case "CUSTOM": .custom
            case "PRESENTATION": .presentation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .preset: "PRESET"
        case .custom: "CUSTOM"
        case .presentation: "PRESENTATION"
        case .other(let value): value
        }
    }
}

extension Figma.PrototypeDevice.Rotation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "CCW_90": .ccw90
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .ccw90: "CCW_90"
        case .other(let value): value
        }
    }
}

extension Figma.PrototypeDevice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case preset
        case custom
        case presentation
        case other(String)
    }
}

extension Figma.PrototypeDevice {
    public enum Rotation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case ccw90
        case other(String)
    }
}
