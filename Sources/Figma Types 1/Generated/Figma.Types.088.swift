import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaintOverride: Hashable, Sendable, JSON.Coded {
        public var fills: [Figma.Paint]?
        @Named("inheritFillStyleId")
        public var inheritFillStyleId: String?

        public init(fills: [Figma.Paint]? = nil, inheritFillStyleId: String? = nil) {
            self.fills = fills
            self.inheritFillStyleId = inheritFillStyleId
        }
    }
}
