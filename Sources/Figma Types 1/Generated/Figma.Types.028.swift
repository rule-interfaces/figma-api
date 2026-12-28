public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryAnalyticsComponentActionsByTeam: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var teamName: String
        public var detachments: Double
        public var insertions: Double
        public var workspaceName: String?

        public init(week: String, teamName: String, detachments: Double, insertions: Double, workspaceName: String? = nil) {
            self.week = week
            self.teamName = teamName
            self.detachments = detachments
            self.insertions = insertions
            self.workspaceName = workspaceName
        }
    }
}
