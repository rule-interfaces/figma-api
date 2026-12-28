public import Coder
public import Email
import Email_JSON
public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var projects: FigmaContracts.API.V1.Teams.Projects { get }
            var components: FigmaContracts.API.V1.Teams.Components { get }
            var componentSets: FigmaContracts.API.V1.Teams.ComponentSets { get }
            var styles: FigmaContracts.API.V1.Teams.Styles { get }
            func create(_ request: FigmaContracts.API.V1.Teams.Request.Create) async throws(Figma.Failure) -> Figma.Team
            func get(teamId: String) async throws(Figma.Failure) -> Figma.Team
            func invite(teamId: String, _ request: FigmaContracts.API.V1.Teams.Request.Invite) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Reply.Invite
            func createFolder(teamId: String, _ request: FigmaContracts.API.V1.Teams.Request.CreateFolder) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Reply.CreateFolder
        }
    }
}

extension FigmaContracts.API.V1.Teams: HTTP.Interface {}

extension FigmaContracts.API.V1.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        HTTP.Body.json(FigmaContracts.API.V1.Teams.Request.Create.self)
    }
}

extension FigmaContracts.API.V1.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
    }
}

extension FigmaContracts.API.V1.Teams.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "invites"
        HTTP.Body.json(FigmaContracts.API.V1.Teams.Request.Invite.self)
    }
}

extension FigmaContracts.API.V1.Teams.CreateFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "folders"
        HTTP.Body.json(FigmaContracts.API.V1.Teams.Request.CreateFolder.self)
    }
}

extension FigmaContracts.API.V1.Teams {
    public enum Request {}
}

extension FigmaContracts.API.V1.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.Create.SharingAudienceControl
        public var description: String?
        public var orgDiscoverability: FigmaContracts.API.V1.Teams.Request.Create.OrgDiscoverability?
        public var workspaceId: String?

        public init(
            name: String,
            sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.Create.SharingAudienceControl,
            description: String? = nil,
            orgDiscoverability: FigmaContracts.API.V1.Teams.Request.Create.OrgDiscoverability? = nil,
            workspaceId: String? = nil
        ) {
            self.name = name
            self.sharingAudienceControl = sharingAudienceControl
            self.description = description
            self.orgDiscoverability = orgDiscoverability
            self.workspaceId = workspaceId
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var emails: [Coder::Coder.Text<Email::Email.Address>]
        public var role: FigmaContracts.API.V1.Teams.Request.Invite.Role

        public init(emails: [Coder::Coder.Text<Email::Email.Address>], role: FigmaContracts.API.V1.Teams.Request.Invite.Role) {
            self.emails = emails
            self.role = role
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.CreateFolder.SharingAudienceControl

        public init(name: String, sharingAudienceControl: FigmaContracts.API.V1.Teams.Request.CreateFolder.SharingAudienceControl) {
            self.name = name
            self.sharingAudienceControl = sharingAudienceControl
        }
    }
}

extension FigmaContracts.API.V1.Teams {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var invites: [FigmaContracts.API.V1.Teams.Reply.Invite.Invites]
        public var errors: [FigmaContracts.API.V1.Teams.Reply.Invite.Errors]

        public init(invites: [FigmaContracts.API.V1.Teams.Reply.Invite.Invites], errors: [FigmaContracts.API.V1.Teams.Reply.Invite.Errors]) {
            self.invites = invites
            self.errors = errors
        }
    }
}

extension FigmaContracts.API.V1.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var sharingAudienceControl: FigmaContracts.API.V1.Teams.Reply.CreateFolder.SharingAudienceControl
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var parentFolderId: String?

        public init(
            id: String,
            name: String,
            sharingAudienceControl: FigmaContracts.API.V1.Teams.Reply.CreateFolder.SharingAudienceControl,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            parentFolderId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.sharingAudienceControl = sharingAudienceControl
            self.createdAt = createdAt
            self.parentFolderId = parentFolderId
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.Create.SharingAudienceControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "org_view": .orgView
            case "org_edit": .orgEdit
            case "invite_only": .inviteOnly
            case "workspace_view": .workspaceView
            case "workspace_edit": .workspaceEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orgView: "org_view"
        case .orgEdit: "org_edit"
        case .inviteOnly: "invite_only"
        case .workspaceView: "workspace_view"
        case .workspaceEdit: "workspace_edit"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.Create.OrgDiscoverability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hidden": .hidden
            case "discoverable": .discoverable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hidden: "hidden"
        case .discoverable: "discoverable"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.Create {
    public enum SharingAudienceControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgView
        case orgEdit
        case inviteOnly
        case workspaceView
        case workspaceEdit
        case other(String)
    }
}

extension FigmaContracts.API.V1.Teams.Request.Create {
    public enum OrgDiscoverability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hidden
        case discoverable
        case other(String)
    }
}

extension FigmaContracts.API.V1.Teams.Request.Invite.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "viewer": .viewer
            case "editor": .editor
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .viewer: "viewer"
        case .editor: "editor"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.Invite {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewer
        case editor
        case admin
        case other(String)
    }
}

extension FigmaContracts.API.V1.Teams.Reply.Invite.Invites.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "viewer": .viewer
            case "editor": .editor
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .viewer: "viewer"
        case .editor: "editor"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Reply.Invite.Invites {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewer
        case editor
        case admin
        case other(String)
    }
}

extension FigmaContracts.API.V1.Teams.Reply.Invite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invites: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var role: FigmaContracts.API.V1.Teams.Reply.Invite.Invites.Role

        public init(email: Coder::Coder.Text<Email::Email.Address>, role: FigmaContracts.API.V1.Teams.Reply.Invite.Invites.Role) {
            self.email = email
            self.role = role
        }
    }
}

extension FigmaContracts.API.V1.Teams.Reply.Invite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var error: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, error: String) {
            self.email = email
            self.error = error
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.CreateFolder.SharingAudienceControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_view": .planView
            case "plan_edit": .planEdit
            case "invite_only": .inviteOnly
            case "workspace_view": .workspaceView
            case "workspace_edit": .workspaceEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planView: "plan_view"
        case .planEdit: "plan_edit"
        case .inviteOnly: "invite_only"
        case .workspaceView: "workspace_view"
        case .workspaceEdit: "workspace_edit"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Request.CreateFolder {
    public enum SharingAudienceControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planView
        case planEdit
        case inviteOnly
        case workspaceView
        case workspaceEdit
        case other(String)
    }
}

extension FigmaContracts.API.V1.Teams.Reply.CreateFolder.SharingAudienceControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_view": .planView
            case "plan_edit": .planEdit
            case "invite_only": .inviteOnly
            case "workspace_view": .workspaceView
            case "workspace_edit": .workspaceEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planView: "plan_view"
        case .planEdit: "plan_edit"
        case .inviteOnly: "invite_only"
        case .workspaceView: "workspace_view"
        case .workspaceEdit: "workspace_edit"
        case .other(let value): value
        }
    }
}

extension FigmaContracts.API.V1.Teams.Reply.CreateFolder {
    public enum SharingAudienceControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planView
        case planEdit
        case inviteOnly
        case workspaceView
        case workspaceEdit
        case other(String)
    }
}
