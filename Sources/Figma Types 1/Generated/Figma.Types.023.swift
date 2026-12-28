public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLog: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var timestamp: Double
        public var action: Figma.ActivityLog.Action
        public var entity: Figma.ActivityLog.Entity
        public var context: Figma.ActivityLog.Context
        public var actor: Figma.ActivityLog.Actor?

        public init(id: String, timestamp: Double, action: Figma.ActivityLog.Action, entity: Figma.ActivityLog.Entity, context: Figma.ActivityLog.Context, actor: Figma.ActivityLog.Actor? = nil) {
            self.id = id
            self.timestamp = timestamp
            self.action = action
            self.entity = entity
            self.context = context
            self.actor = actor
        }
    }
}

extension Figma.ActivityLog.Entity {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .activityLogFileEntity(try Figma.ActivityLogFileEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .activityLogUserEntity(try Figma.ActivityLogUserEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_repo") { return .activityLogFileRepoEntity(try Figma.ActivityLogFileRepoEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plugin") { return .activityLogPluginEntity(try Figma.ActivityLogPluginEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("widget") { return .activityLogWidgetEntity(try Figma.ActivityLogWidgetEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") { return .activityLogProjectEntity(try Figma.ActivityLogProjectEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("team") { return .activityLogTeamEntity(try Figma.ActivityLogTeamEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workspace") { return .activityLogWorkspaceEntity(try Figma.ActivityLogWorkspaceEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("org") { return .activityLogOrgEntity(try Figma.ActivityLogOrgEntity.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .activityLogUserEntity(let value): try Figma.ActivityLogUserEntity.coder.json(value)
                case .activityLogFileEntity(let value): try Figma.ActivityLogFileEntity.coder.json(value)
                case .activityLogFileRepoEntity(let value): try Figma.ActivityLogFileRepoEntity.coder.json(value)
                case .activityLogProjectEntity(let value): try Figma.ActivityLogProjectEntity.coder.json(value)
                case .activityLogTeamEntity(let value): try Figma.ActivityLogTeamEntity.coder.json(value)
                case .activityLogWorkspaceEntity(let value): try Figma.ActivityLogWorkspaceEntity.coder.json(value)
                case .activityLogOrgEntity(let value): try Figma.ActivityLogOrgEntity.coder.json(value)
                case .activityLogPluginEntity(let value): try Figma.ActivityLogPluginEntity.coder.json(value)
                case .activityLogWidgetEntity(let value): try Figma.ActivityLogWidgetEntity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.ActivityLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String?
        public var id: String?
        public var email: String?

        public init(name: String, type: String? = nil, id: String? = nil, email: String? = nil) {
            self.name = name
            self.type = type
            self.id = id
            self.email = email
        }
    }
}

extension Figma.ActivityLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var details: JSON?

        public init(type: String, details: JSON? = nil) {
            self.type = type
            self.details = details
        }
    }
}

extension Figma.ActivityLog {
    public enum Entity: Hashable, Sendable, JSON.Coded {
        indirect case activityLogUserEntity(Figma.ActivityLogUserEntity)
        indirect case activityLogFileEntity(Figma.ActivityLogFileEntity)
        indirect case activityLogFileRepoEntity(Figma.ActivityLogFileRepoEntity)
        indirect case activityLogProjectEntity(Figma.ActivityLogProjectEntity)
        indirect case activityLogTeamEntity(Figma.ActivityLogTeamEntity)
        indirect case activityLogWorkspaceEntity(Figma.ActivityLogWorkspaceEntity)
        indirect case activityLogOrgEntity(Figma.ActivityLogOrgEntity)
        indirect case activityLogPluginEntity(Figma.ActivityLogPluginEntity)
        indirect case activityLogWidgetEntity(Figma.ActivityLogWidgetEntity)
        case other(JSON)
    }
}

extension Figma.ActivityLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var isFigmaSupportTeamAction: Bool
        public var orgId: String
        public var clientName: String?
        public var teamId: String?

        public init(ipAddress: String, isFigmaSupportTeamAction: Bool, orgId: String, clientName: String? = nil, teamId: String? = nil) {
            self.ipAddress = ipAddress
            self.isFigmaSupportTeamAction = isFigmaSupportTeamAction
            self.orgId = orgId
            self.clientName = clientName
            self.teamId = teamId
        }
    }
}
