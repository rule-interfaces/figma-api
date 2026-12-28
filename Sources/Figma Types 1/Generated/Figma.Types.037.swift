public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsVariableUsagesByAsset: Hashable, Sendable, JSON.Coded {
        public var variableKey: String
        public var variableName: String
        public var variableType: String
        public var collectionKey: String
        public var collectionName: String
        public var usages: Double
        public var teamsUsing: Double
        public var filesUsing: Double

        public init(variableKey: String, variableName: String, variableType: String, collectionKey: String, collectionName: String, usages: Double, teamsUsing: Double, filesUsing: Double) {
            self.variableKey = variableKey
            self.variableName = variableName
            self.variableType = variableType
            self.collectionKey = collectionKey
            self.collectionName = collectionName
            self.usages = usages
            self.teamsUsing = teamsUsing
            self.filesUsing = filesUsing
        }
    }
}
