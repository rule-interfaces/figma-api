import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArcData: Hashable, Sendable, JSON.Coded {
        @Named("startingAngle")
        public var startingAngle: Double
        @Named("endingAngle")
        public var endingAngle: Double
        @Named("innerRadius")
        public var innerRadius: Double

        public init(startingAngle: Double, endingAngle: Double, innerRadius: Double) {
            self.startingAngle = startingAngle
            self.endingAngle = endingAngle
            self.innerRadius = innerRadius
        }
    }
}
