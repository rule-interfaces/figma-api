public import Coder
public import Figma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension FigmaContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meta: Meta.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Projects.Meta.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Projects.Meta: HTTP.Interface {}

extension FigmaContracts.API.V1.Projects.Meta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "meta"
    }
}

extension FigmaContracts.API.V1.Projects.Meta {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Projects.Meta.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var fileCount: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var thumbnailUrl: String?

        public init(
            id: String,
            name: String,
            fileCount: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            thumbnailUrl: String? = nil
        ) {
            self.id = id
            self.name = name
            self.fileCount = fileCount
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.thumbnailUrl = thumbnailUrl
        }
    }
}
