public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiUsageDailyRow: Hashable, Sendable, JSON.Coded {
        public var planId: String
        public var userId: String
        public var day: String
        public var editorType: Figma.AiUsageDailyRow.EditorType
        public var seatCreditsSum: Int64
        public var planCreditsSum: Int64
        public var meteringPeriodStart: String
        public var meteringPeriodEnd: String
        public var userEmail: String?
        public var workspaceId: String?
        public var workspaceName: String?
        public var teamId: String?
        public var teamName: String?
        public var licenseGroupId: String?
        public var licenseGroupName: String?

        public init(
            planId: String,
            userId: String,
            day: String,
            editorType: Figma.AiUsageDailyRow.EditorType,
            seatCreditsSum: Int64,
            planCreditsSum: Int64,
            meteringPeriodStart: String,
            meteringPeriodEnd: String,
            userEmail: String? = nil,
            workspaceId: String? = nil,
            workspaceName: String? = nil,
            teamId: String? = nil,
            teamName: String? = nil,
            licenseGroupId: String? = nil,
            licenseGroupName: String? = nil
        ) {
            self.planId = planId
            self.userId = userId
            self.day = day
            self.editorType = editorType
            self.seatCreditsSum = seatCreditsSum
            self.planCreditsSum = planCreditsSum
            self.meteringPeriodStart = meteringPeriodStart
            self.meteringPeriodEnd = meteringPeriodEnd
            self.userEmail = userEmail
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
            self.teamId = teamId
            self.teamName = teamName
            self.licenseGroupId = licenseGroupId
            self.licenseGroupName = licenseGroupName
        }
    }
}

extension Figma.AiUsageDailyRow.EditorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "design": .design
            case "figjam": .figjam
            case "slides": .slides
            case "sites": .sites
            case "buzz": .buzz
            case "make": .make
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .design: "design"
        case .figjam: "figjam"
        case .slides: "slides"
        case .sites: "sites"
        case .buzz: "buzz"
        case .make: "make"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Figma.AiUsageDailyRow {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case design
        case figjam
        case slides
        case sites
        case buzz
        case make
        case notApplicable
        case other(String)
    }
}
