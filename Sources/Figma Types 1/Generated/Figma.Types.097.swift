import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorTextBackground: Hashable, Sendable, JSON.Coded {
        public var fills: [Figma.Paint]
        @Named("cornerRadius")
        public var cornerRadius: Double?
        @Named("cornerSmoothing")
        public var cornerSmoothing: Double?
        @Named("rectangleCornerRadii")
        public var rectangleCornerRadii: [Double]?
        public var styles: [String: String]?

        public init(fills: [Figma.Paint], cornerRadius: Double? = nil, cornerSmoothing: Double? = nil, rectangleCornerRadii: [Double]? = nil, styles: [String: String]? = nil) {
            self.fills = fills
            self.cornerRadius = cornerRadius
            self.cornerSmoothing = cornerSmoothing
            self.rectangleCornerRadii = rectangleCornerRadii
            self.styles = styles
        }
    }
}
