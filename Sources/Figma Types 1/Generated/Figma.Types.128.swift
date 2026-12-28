public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageFilters: Hashable, Sendable, JSON.Coded {
        public var exposure: Double?
        public var contrast: Double?
        public var saturation: Double?
        public var temperature: Double?
        public var tint: Double?
        public var highlights: Double?
        public var shadows: Double?

        public init(exposure: Double? = nil, contrast: Double? = nil, saturation: Double? = nil, temperature: Double? = nil, tint: Double? = nil, highlights: Double? = nil, shadows: Double? = nil) {
            self.exposure = exposure
            self.contrast = contrast
            self.saturation = saturation
            self.temperature = temperature
            self.tint = tint
            self.highlights = highlights
            self.shadows = shadows
        }
    }
}
