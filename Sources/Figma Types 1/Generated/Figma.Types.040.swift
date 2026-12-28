public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var eventType: Figma.Webhook.EventType
        public var teamId: String
        public var context: String
        public var contextId: String
        public var planApiId: String
        public var status: Figma.Webhook.Status
        public var passcode: String
        public var endpoint: String
        public var clientId: String?
        public var description: String?

        public init(
            id: String,
            eventType: Figma.Webhook.EventType,
            teamId: String,
            context: String,
            contextId: String,
            planApiId: String,
            status: Figma.Webhook.Status,
            passcode: String,
            endpoint: String,
            clientId: String? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.eventType = eventType
            self.teamId = teamId
            self.context = context
            self.contextId = contextId
            self.planApiId = planApiId
            self.status = status
            self.passcode = passcode
            self.endpoint = endpoint
            self.clientId = clientId
            self.description = description
        }
    }
}

extension Figma.Webhook.EventType {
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

extension Figma.Webhook.Status {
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

extension Figma.Webhook {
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

extension Figma.Webhook {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
