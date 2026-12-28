public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsComponentUsagesByFile: Hashable, Sendable, JSON.Coded {
        public var fileName: String
        public var teamName: String
        public var usages: Double
        public var workspaceName: String?

        public init(fileName: String, teamName: String, usages: Double, workspaceName: String? = nil) {
            self.fileName = fileName
            self.teamName = teamName
            self.usages = usages
            self.workspaceName = workspaceName
        }
    }
}
