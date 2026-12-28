public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V2.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func list(folderId: String) async throws(Figma.Failure) -> FigmaContracts.API.V2.Folders.Folders.Reply.List
        }
    }
}

extension FigmaContracts.API.V2.Folders.Folders: HTTP.Interface {}

extension FigmaContracts.API.V2.Folders.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "folders"
    }
}

extension FigmaContracts.API.V2.Folders.Folders {
    public enum Reply {}
}

extension FigmaContracts.API.V2.Folders.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var folders: [Figma.Folder]

        public init(name: String, folders: [Figma.Folder]) {
            self.name = name
            self.folders = folders
        }
    }
}
