public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var sharingAudienceControl: Figma.Team.SharingAudienceControl
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var orgDiscoverability: Figma.Team.OrgDiscoverability?
        public var workspaceId: String?
        public var ownerUserId: String?

        public init(
            id: String,
            name: String,
            sharingAudienceControl: Figma.Team.SharingAudienceControl,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            orgDiscoverability: Figma.Team.OrgDiscoverability? = nil,
            workspaceId: String? = nil,
            ownerUserId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.sharingAudienceControl = sharingAudienceControl
            self.createdAt = createdAt
            self.description = description
            self.orgDiscoverability = orgDiscoverability
            self.workspaceId = workspaceId
            self.ownerUserId = ownerUserId
        }
    }
}

extension Figma.Team.SharingAudienceControl {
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

extension Figma.Team.OrgDiscoverability {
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

extension Figma.Team {
    public enum SharingAudienceControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgView
        case orgEdit
        case inviteOnly
        case workspaceView
        case workspaceEdit
        case other(String)
    }
}

extension Figma.Team {
    public enum OrgDiscoverability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hidden
        case discoverable
        case other(String)
    }
}
