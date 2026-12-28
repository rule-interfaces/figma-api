import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnMediaHitTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Figma.OnMediaHitTrigger.TypeValue
        @Named("mediaHitTime")
        public var mediaHitTime: Double

        public init(mediaHitTime: Double) {
            self.mediaHitTime = mediaHitTime
            self.type = .onMediaHit
        }

        private init(type: Figma.OnMediaHitTrigger.TypeValue, mediaHitTime: Double) {
            self.type = type
            self.mediaHitTime = mediaHitTime
        }
    }
}

extension Figma.OnMediaHitTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Figma.OnMediaHitTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onMediaHit = "ON_MEDIA_HIT"
    }
}
