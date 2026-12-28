public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsVariableActionsByAsset: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var variableKey: String
        public var variableName: String
        public var variableType: String
        public var collectionKey: String
        public var collectionName: String
        public var detachments: Double
        public var insertions: Double

        public init(week: String, variableKey: String, variableName: String, variableType: String, collectionKey: String, collectionName: String, detachments: Double, insertions: Double) {
            self.week = week
            self.variableKey = variableKey
            self.variableName = variableName
            self.variableType = variableType
            self.collectionKey = collectionKey
            self.collectionName = collectionName
            self.detachments = detachments
            self.insertions = insertions
        }
    }
}
