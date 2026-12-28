public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsComponentActionsByAsset: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var componentKey: String
        public var componentName: String
        public var detachments: Double
        public var insertions: Double
        public var componentSetKey: String?
        public var componentSetName: String?

        public init(week: String, componentKey: String, componentName: String, detachments: Double, insertions: Double, componentSetKey: String? = nil, componentSetName: String? = nil) {
            self.week = week
            self.componentKey = componentKey
            self.componentName = componentName
            self.detachments = detachments
            self.insertions = insertions
            self.componentSetKey = componentSetKey
            self.componentSetName = componentSetName
        }
    }
}
