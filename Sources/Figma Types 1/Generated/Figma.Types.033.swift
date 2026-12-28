public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsStyleUsagesByAsset: Hashable, Sendable, JSON.Coded {
        public var styleKey: String
        public var styleName: String
        public var styleType: String
        public var usages: Double
        public var teamsUsing: Double
        public var filesUsing: Double

        public init(styleKey: String, styleName: String, styleType: String, usages: Double, teamsUsing: Double, filesUsing: Double) {
            self.styleKey = styleKey
            self.styleName = styleName
            self.styleType = styleType
            self.usages = usages
            self.teamsUsing = teamsUsing
            self.filesUsing = filesUsing
        }
    }
}
