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

extension FigmaContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var requests: FigmaContracts.API.V2.Webhooks.Requests { get }
            func list(_ query: FigmaContracts.API.V2.Webhooks.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V2.Webhooks.Reply.List
            func create(_ request: FigmaContracts.API.V2.Webhooks.Request.Create) async throws(Figma.Failure) -> Figma.Webhook
            func get(webhookId: String) async throws(Figma.Failure) -> Figma.Webhook
            func update(webhookId: String, _ request: FigmaContracts.API.V2.Webhooks.Request.Update) async throws(Figma.Failure) -> Figma.Webhook
            func delete(webhookId: String) async throws(Figma.Failure) -> Figma.Webhook
        }
    }
}

extension FigmaContracts.API.V2.Webhooks: HTTP.Interface {}

extension FigmaContracts.API.V2.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks"
        HTTP.Query.form(FigmaContracts.API.V2.Webhooks.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V2.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/webhooks"
        HTTP.Body.json(FigmaContracts.API.V2.Webhooks.Request.Create.self)
    }
}

extension FigmaContracts.API.V2.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks"
        \.webhookId
    }
}

extension FigmaContracts.API.V2.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/webhooks"
        \.webhookId
        HTTP.Body.json(FigmaContracts.API.V2.Webhooks.Request.Update.self)
    }
}

extension FigmaContracts.API.V2.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/webhooks"
        \.webhookId
    }
}

extension FigmaContracts.API.V2.Webhooks {
    public enum Request {}
}

extension FigmaContracts.API.V2.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var context: String?
        public var contextId: String?
        public var planApiId: String?
        public var cursor: String?

        public init(context: String? = nil, contextId: String? = nil, planApiId: String? = nil, cursor: String? = nil) {
            self.context = context
            self.contextId = contextId
            self.planApiId = planApiId
            self.cursor = cursor
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: FigmaContracts.API.V2.Webhooks.Request.Create.EventType
        public var context: String
        public var contextId: String
        public var endpoint: String
        public var passcode: String
        public var teamId: String?
        public var status: FigmaContracts.API.V2.Webhooks.Request.Create.Status?
        public var description: String?

        public init(
            eventType: FigmaContracts.API.V2.Webhooks.Request.Create.EventType,
            context: String,
            contextId: String,
            endpoint: String,
            passcode: String,
            teamId: String? = nil,
            status: FigmaContracts.API.V2.Webhooks.Request.Create.Status? = nil,
            description: String? = nil
        ) {
            self.eventType = eventType
            self.context = context
            self.contextId = contextId
            self.endpoint = endpoint
            self.passcode = passcode
            self.teamId = teamId
            self.status = status
            self.description = description
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var eventType: FigmaContracts.API.V2.Webhooks.Request.Update.EventType
        public var endpoint: String
        public var passcode: String
        public var status: FigmaContracts.API.V2.Webhooks.Request.Update.Status?
        public var description: String?

        public init(
            eventType: FigmaContracts.API.V2.Webhooks.Request.Update.EventType,
            endpoint: String,
            passcode: String,
            status: FigmaContracts.API.V2.Webhooks.Request.Update.Status? = nil,
            description: String? = nil
        ) {
            self.eventType = eventType
            self.endpoint = endpoint
            self.passcode = passcode
            self.status = status
            self.description = description
        }
    }
}

extension FigmaContracts.API.V2.Webhooks {
    public enum Reply {}
}

extension FigmaContracts.API.V2.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Figma.Webhook]
        public var pagination: Figma.ResponsePagination?

        public init(webhooks: [Figma.Webhook], pagination: Figma.ResponsePagination? = nil) {
            self.webhooks = webhooks
            self.pagination = pagination
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Create.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PING": .ping
            case "FILE_UPDATE": .fileUpdate
            case "FILE_VERSION_UPDATE": .fileVersionUpdate
            case "FILE_DELETE": .fileDelete
            case "LIBRARY_PUBLISH": .libraryPublish
            case "FILE_COMMENT": .fileComment
            case "DEV_MODE_STATUS_UPDATE": .devModeStatusUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ping: "PING"
        case .fileUpdate: "FILE_UPDATE"
        case .fileVersionUpdate: "FILE_VERSION_UPDATE"
        case .fileDelete: "FILE_DELETE"
        case .libraryPublish: "LIBRARY_PUBLISH"
        case .fileComment: "FILE_COMMENT"
        case .devModeStatusUpdate: "DEV_MODE_STATUS_UPDATE"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Create {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ping
        case fileUpdate
        case fileVersionUpdate
        case fileDelete
        case libraryPublish
        case fileComment
        case devModeStatusUpdate
        case other(String)
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Update.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PING": .ping
            case "FILE_UPDATE": .fileUpdate
            case "FILE_VERSION_UPDATE": .fileVersionUpdate
            case "FILE_DELETE": .fileDelete
            case "LIBRARY_PUBLISH": .libraryPublish
            case "FILE_COMMENT": .fileComment
            case "DEV_MODE_STATUS_UPDATE": .devModeStatusUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ping: "PING"
        case .fileUpdate: "FILE_UPDATE"
        case .fileVersionUpdate: "FILE_VERSION_UPDATE"
        case .fileDelete: "FILE_DELETE"
        case .libraryPublish: "LIBRARY_PUBLISH"
        case .fileComment: "FILE_COMMENT"
        case .devModeStatusUpdate: "DEV_MODE_STATUS_UPDATE"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Update {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ping
        case fileUpdate
        case fileVersionUpdate
        case fileDelete
        case libraryPublish
        case fileComment
        case devModeStatusUpdate
        case other(String)
    }
}

extension FigmaContracts.API.V2.Webhooks.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
