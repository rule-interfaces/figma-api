import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColorStop: Hashable, Sendable, JSON.Coded {
        public var position: Double
        public var color: Figma.RGBA
        @Named("boundVariables")
        public var boundVariables: Figma.ColorStop.BoundVariables?

        public init(position: Double, color: Figma.RGBA, boundVariables: Figma.ColorStop.BoundVariables? = nil) {
            self.position = position
            self.color = color
            self.boundVariables = boundVariables
        }
    }
}

extension Figma.ColorStop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoundVariables: Hashable, Sendable, JSON.Coded {
        public var color: Figma.VariableAlias?

        public init(color: Figma.VariableAlias? = nil) {
            self.color = color
        }
    }
}
