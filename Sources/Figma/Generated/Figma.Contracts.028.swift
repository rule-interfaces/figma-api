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

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActivityLogs: ActivityLogs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: FigmaContracts.API.V1.ActivityLogs.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.ActivityLogs.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.ActivityLogs: HTTP.Interface {}

extension FigmaContracts.API.V1.ActivityLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/activity_logs"
        HTTP.Query.form(FigmaContracts.API.V1.ActivityLogs.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.ActivityLogs {
    public enum Request {}
}

extension FigmaContracts.API.V1.ActivityLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var events: String?
        public var startTime: Double?
        public var endTime: Double?
        public var limit: Double?
        public var order: FigmaContracts.API.V1.ActivityLogs.Request.ListQuery.Order?

        public init(events: String? = nil, startTime: Double? = nil, endTime: Double? = nil, limit: Double? = nil, order: FigmaContracts.API.V1.ActivityLogs.Request.ListQuery.Order? = nil) {
            self.events = events
            self.startTime = startTime
            self.endTime = endTime
            self.limit = limit
            self.order = order
        }
    }
}

extension FigmaContracts.API.V1.ActivityLogs {
    public enum Reply {}
}

extension FigmaContracts.API.V1.ActivityLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var status: Double?
        public var error: Bool?
        public var meta: FigmaContracts.API.V1.ActivityLogs.Reply.List.Meta?

        public init(status: Double? = nil, error: Bool? = nil, meta: FigmaContracts.API.V1.ActivityLogs.Reply.List.Meta? = nil) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.ActivityLogs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension FigmaContracts.API.V1.ActivityLogs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension FigmaContracts.API.V1.ActivityLogs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var activityLogs: [Figma.ActivityLog]?
        public var cursor: String?
        public var nextPage: Bool?

        public init(activityLogs: [Figma.ActivityLog]? = nil, cursor: String? = nil, nextPage: Bool? = nil) {
            self.activityLogs = activityLogs
            self.cursor = cursor
            self.nextPage = nextPage
        }
    }
}
