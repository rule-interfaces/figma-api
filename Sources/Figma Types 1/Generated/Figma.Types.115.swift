import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextureEffect: Hashable, Sendable, JSON.Coded {
        public let type: Figma.TextureEffect.TypeValue
        public var visible: Bool
        @Named("noiseSize")
        public var noiseSize: Double
        public var radius: Double
        @Named("clipToShape")
        public var clipToShape: Bool

        public init(visible: Bool, noiseSize: Double, radius: Double, clipToShape: Bool) {
            self.visible = visible
            self.noiseSize = noiseSize
            self.radius = radius
            self.clipToShape = clipToShape
            self.type = .texture
        }

        private init(type: Figma.TextureEffect.TypeValue, visible: Bool, noiseSize: Double, radius: Double, clipToShape: Bool) {
            self.type = type
            self.visible = visible
            self.noiseSize = noiseSize
            self.radius = radius
            self.clipToShape = clipToShape
        }
    }
}

extension Figma.TextureEffect.TypeValue {
    public var description: String { rawValue }
}

extension Figma.TextureEffect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case texture = "TEXTURE"
    }
}
