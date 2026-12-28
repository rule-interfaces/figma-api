public import Figma_Types
public import Figma_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1.AiUsage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Daily: Daily.Interface, Sendable {
        public protocol Interface {
            func list(_ query: FigmaContracts.API.V1.AiUsage.Daily.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.AiUsage.Daily.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.AiUsage.Daily: HTTP.Interface {}

extension FigmaContracts.API.V1.AiUsage.Daily.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ai_usage/daily"
        HTTP.Query.form(FigmaContracts.API.V1.AiUsage.Daily.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.AiUsage.Daily {
    public enum Request {}
}

extension FigmaContracts.API.V1.AiUsage.Daily.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var endDate: String
        public var userEmail: String?
        public var limit: Int64?
        public var cursor: String?

        public init(startDate: String, endDate: String, userEmail: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.userEmail = userEmail
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension FigmaContracts.API.V1.AiUsage.Daily {
    public enum Reply {}
}

extension FigmaContracts.API.V1.AiUsage.Daily.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var rows: [Figma.AiUsageDailyRow]
        public var nextCursor: String
        public var hasNextPage: Bool

        public init(rows: [Figma.AiUsageDailyRow], nextCursor: String, hasNextPage: Bool) {
            self.rows = rows
            self.nextCursor = nextCursor
            self.hasNextPage = hasNextPage
        }
    }
}
