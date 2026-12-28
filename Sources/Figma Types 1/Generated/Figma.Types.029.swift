public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsComponentUsagesByAsset: Hashable, Sendable, JSON.Coded {
        public var componentKey: String
        public var componentName: String
        public var usages: Double
        public var teamsUsing: Double
        public var filesUsing: Double
        public var componentSetKey: String?
        public var componentSetName: String?

        public init(componentKey: String, componentName: String, usages: Double, teamsUsing: Double, filesUsing: Double, componentSetKey: String? = nil, componentSetName: String? = nil) {
            self.componentKey = componentKey
            self.componentName = componentName
            self.usages = usages
            self.teamsUsing = teamsUsing
            self.filesUsing = filesUsing
            self.componentSetKey = componentSetKey
            self.componentSetName = componentSetName
        }
    }
}
