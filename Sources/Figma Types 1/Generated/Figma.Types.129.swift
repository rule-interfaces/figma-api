import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NormalBlurEffect: Hashable, Sendable, JSON.Coded {
        public var type: Figma.NormalBlurEffect.TypeValue
        public var visible: Bool
        public var radius: Double
        @Named("blurType")
        public var blurType: String?
        @Named("boundVariables")
        public var boundVariables: Figma.NormalBlurEffect.BoundVariables?

        public init(type: Figma.NormalBlurEffect.TypeValue, visible: Bool, radius: Double, blurType: String? = nil, boundVariables: Figma.NormalBlurEffect.BoundVariables? = nil) {
            self.type = type
            self.visible = visible
            self.radius = radius
            self.blurType = blurType
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.NormalBlurEffect.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LAYER_BLUR": .layerBlur
            case "BACKGROUND_BLUR": .backgroundBlur
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .layerBlur: "LAYER_BLUR"
        case .backgroundBlur: "BACKGROUND_BLUR"
        case .other(let value): value
        }
    }
}

extension Figma.NormalBlurEffect {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case layerBlur
        case backgroundBlur
        case other(String)
    }
}

extension Figma.NormalBlurEffect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var radius: Figma.VariableAlias?

        public init(radius: Figma.VariableAlias? = nil) {
            self.radius = radius
        }
    }
}
