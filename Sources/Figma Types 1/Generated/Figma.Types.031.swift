public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsStyleActionsByAsset: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var styleKey: String
        public var styleName: String
        public var styleType: String
        public var detachments: Double
        public var insertions: Double

        public init(week: String, styleKey: String, styleName: String, styleType: String, detachments: Double, insertions: Double) {
            self.week = week
            self.styleKey = styleKey
            self.styleName = styleName
            self.styleType = styleType
            self.detachments = detachments
            self.insertions = insertions
        }
    }
}
