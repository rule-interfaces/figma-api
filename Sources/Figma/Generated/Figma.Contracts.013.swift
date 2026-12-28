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

extension FigmaContracts.API.V1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DevResources: DevResources.Interface, Sendable {
        public protocol Interface {
            func list(fileKey: String, _ query: FigmaContracts.API.V1.Files.DevResources.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.DevResources.Reply.List
            func delete(fileKey: String, devResourceId: String) async throws(Figma.Failure)
        }
    }
}

extension FigmaContracts.API.V1.Files.DevResources: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.DevResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "dev_resources"
        HTTP.Query.form(FigmaContracts.API.V1.Files.DevResources.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Files.DevResources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/files"
        \.fileKey
        "dev_resources"
        \.devResourceId
    }
}

extension FigmaContracts.API.V1.Files.DevResources {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.DevResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var nodeIds: String?

        public init(nodeIds: String? = nil) {
            self.nodeIds = nodeIds
        }
    }
}

extension FigmaContracts.API.V1.Files.DevResources {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.DevResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var devResources: [Figma.DevResource]

        public init(devResources: [Figma.DevResource]) {
            self.devResources = devResources
        }
    }
}
