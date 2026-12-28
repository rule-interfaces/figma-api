public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperLogAction: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public var eventSource: Figma.DeveloperLogAction.EventSource

        public init(eventName: String, eventSource: Figma.DeveloperLogAction.EventSource) {
            self.eventName = eventName
            self.eventSource = eventSource
        }
    }
}

extension Figma.DeveloperLogAction.EventSource {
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

extension Figma.DeveloperLogAction {
    public enum EventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restApi
        case mcpServer
        case other(String)
    }
}
