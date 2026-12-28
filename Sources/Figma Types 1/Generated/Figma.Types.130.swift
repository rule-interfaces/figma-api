import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressiveBlurEffect: Hashable, Sendable, JSON.Coded {
        @Named("blurType")
        public let blurType: Figma.ProgressiveBlurEffect.BlurType
        @Named("startRadius")
        public var startRadius: Double
        @Named("startOffset")
        public var startOffset: Figma.Vector
        @Named("endOffset")
        public var endOffset: Figma.Vector
        public var type: Figma.ProgressiveBlurEffect.TypeValue
        public var visible: Bool
        public var radius: Double
        @Named("boundVariables")
        public var boundVariables: Figma.ProgressiveBlurEffect.BoundVariables?

        public init(
            startRadius: Double,
            startOffset: Figma.Vector,
            endOffset: Figma.Vector,
            type: Figma.ProgressiveBlurEffect.TypeValue,
            visible: Bool,
            radius: Double,
            boundVariables: Figma.ProgressiveBlurEffect.BoundVariables? = nil
        ) {
            self.startRadius = startRadius
            self.startOffset = startOffset
            self.endOffset = endOffset
            self.type = type
            self.visible = visible
            self.radius = radius
            self.boundVariables = boundVariables
            self.blurType = .progressive
        }

        private init(
            blurType: Figma.ProgressiveBlurEffect.BlurType,
            startRadius: Double,
            startOffset: Figma.Vector,
            endOffset: Figma.Vector,
            type: Figma.ProgressiveBlurEffect.TypeValue,
            visible: Bool,
            radius: Double,
            boundVariables: Figma.ProgressiveBlurEffect.BoundVariables?
        ) {
            self.blurType = blurType
            self.startRadius = startRadius
            self.startOffset = startOffset
            self.endOffset = endOffset
            self.type = type
            self.visible = visible
            self.radius = radius
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.ProgressiveBlurEffect.BlurType {
    public var description: String { rawValue }
}

extension Figma.ProgressiveBlurEffect.TypeValue {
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

extension Figma.ProgressiveBlurEffect {
    public enum BlurType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case progressive = "PROGRESSIVE"
    }
}

extension Figma.ProgressiveBlurEffect {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case layerBlur
        case backgroundBlur
        case other(String)
    }
}

extension Figma.ProgressiveBlurEffect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var radius: Figma.VariableAlias?

        public init(radius: Figma.VariableAlias? = nil) {
            self.radius = radius
        }
    }
}
