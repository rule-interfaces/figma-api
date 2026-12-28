public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeveloperLogs: DeveloperLogs.Interface, Sendable {
        public protocol Interface {
            func create(_ request: FigmaContracts.API.V1.DeveloperLogs.Request.Create) async throws(Figma.Failure) -> FigmaContracts.API.V1.DeveloperLogs.Reply.Create
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs: HTTP.Interface {}

extension FigmaContracts.API.V1.DeveloperLogs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/developer_logs"
        HTTP.Body.json(FigmaContracts.API.V1.DeveloperLogs.Request.Create.self)
    }
}

extension FigmaContracts.API.V1.DeveloperLogs {
    public enum Request {}
}

extension FigmaContracts.API.V1.DeveloperLogs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tokenType: FigmaContracts.API.V1.DeveloperLogs.Request.Create.TokenType?
        public var token: String?
        public var tokenName: String?
        public var userEmail: String?
        public var ipAddress: String?
        public var eventSource: FigmaContracts.API.V1.DeveloperLogs.Request.Create.EventSource?
        public var dateRange: FigmaContracts.API.V1.DeveloperLogs.Request.Create.DateRange?
        public var limit: Int64?
        public var cursor: String?

        public init(
            tokenType: FigmaContracts.API.V1.DeveloperLogs.Request.Create.TokenType? = nil,
            token: String? = nil,
            tokenName: String? = nil,
            userEmail: String? = nil,
            ipAddress: String? = nil,
            eventSource: FigmaContracts.API.V1.DeveloperLogs.Request.Create.EventSource? = nil,
            dateRange: FigmaContracts.API.V1.DeveloperLogs.Request.Create.DateRange? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.tokenType = tokenType
            self.token = token
            self.tokenName = tokenName
            self.userEmail = userEmail
            self.ipAddress = ipAddress
            self.eventSource = eventSource
            self.dateRange = dateRange
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs {
    public enum Reply {}
}

extension FigmaContracts.API.V1.DeveloperLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Error
        public var meta: FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Meta

        public init(status: Double, meta: FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Meta) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Error, meta: FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Meta) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create.TokenType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_access_token": .planAccessToken
            case "developer_token": .developerToken
            case "oauth_token": .oauthToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planAccessToken: "plan_access_token"
        case .developerToken: "developer_token"
        case .oauthToken: "oauth_token"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create.EventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rest_api": .restApi
            case "mcp_server": .mcpServer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restApi: "rest_api"
        case .mcpServer: "mcp_server"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create.DateRange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "last_24h": .last24H
            case "last_7d": .last7D
            case "last_30d": .last30D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .last24H: "last_24h"
        case .last7D: "last_7d"
        case .last30D: "last_30d"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create {
    public enum TokenType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planAccessToken
        case developerToken
        case oauthToken
        case other(String)
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create {
    public enum EventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restApi
        case mcpServer
        case other(String)
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Request.Create {
    public enum DateRange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last24H
        case last7D
        case last30D
        case other(String)
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Reply.Create.Error {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Reply.Create {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.DeveloperLogs.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var items: [Figma.DeveloperLog]
        public var hasMore: Bool
        public var cursor: String?

        public init(items: [Figma.DeveloperLog], hasMore: Bool, cursor: String? = nil) {
            self.items = items
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}
