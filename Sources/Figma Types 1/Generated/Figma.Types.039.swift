public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var parentFolderId: String?
        public var sharingAudienceControl: Figma.Folder.SharingAudienceControl?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            name: String,
            parentFolderId: String? = nil,
            sharingAudienceControl: Figma.Folder.SharingAudienceControl? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.parentFolderId = parentFolderId
            self.sharingAudienceControl = sharingAudienceControl
            self.createdAt = createdAt
        }
    }
}

extension Figma.Folder.SharingAudienceControl {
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

extension Figma.Folder {
    public enum SharingAudienceControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planView
        case planEdit
        case inviteOnly
        case workspaceView
        case workspaceEdit
        case other(String)
    }
}
