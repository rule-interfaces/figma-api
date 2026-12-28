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

extension FigmaContracts.API.V1.Analytics.Libraries.Component {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func list(
                fileKey: String,
                _ query: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery
            ) async throws(Figma.Failure) -> FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions: HTTP.Interface {}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/analytics/libraries"
        \.fileKey
        "component/actions"
        HTTP.Query.form(FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions {
    public enum Request {}
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var groupBy: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery.GroupBy
        public var cursor: String?
        public var startDate: String?
        public var endDate: String?

        public init(groupBy: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery.GroupBy, cursor: String? = nil, startDate: String? = nil, endDate: String? = nil) {
            self.groupBy = groupBy
            self.cursor = cursor
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var rows: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List.Rows
        public var nextPage: Bool
        public var cursor: String?

        public init(rows: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List.Rows, nextPage: Bool, cursor: String? = nil) {
            self.rows = rows
            self.nextPage = nextPage
            self.cursor = cursor
        }
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery.GroupBy {
    public var description: String { rawValue }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Request.ListQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case component
        case team
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List.Rows {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .libraryAnalyticsComponentActionsByAssetList(try JSON.Array(Figma.LibraryAnalyticsComponentActionsByAsset.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .libraryAnalyticsComponentActionsByTeamList(try JSON.Array(Figma.LibraryAnalyticsComponentActionsByTeam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .libraryAnalyticsComponentActionsByAssetList(let value): try JSON.Array(Figma.LibraryAnalyticsComponentActionsByAsset.coder).json(value)
                case .libraryAnalyticsComponentActionsByTeamList(let value): try JSON.Array(Figma.LibraryAnalyticsComponentActionsByTeam.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component.Actions.Reply.List {
    public enum Rows: Hashable, Sendable, JSON.Coded {
        indirect case libraryAnalyticsComponentActionsByAssetList([Figma.LibraryAnalyticsComponentActionsByAsset])
        indirect case libraryAnalyticsComponentActionsByTeamList([Figma.LibraryAnalyticsComponentActionsByTeam])
        case other(JSON)
    }
}
