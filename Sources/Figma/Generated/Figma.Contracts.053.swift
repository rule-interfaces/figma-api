public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var folders: FigmaContracts.API.V2.Folders.Folders { get }
            var files: FigmaContracts.API.V2.Folders.Files { get }
            var meta: FigmaContracts.API.V2.Folders.Meta { get }
        }
    }
}

extension FigmaContracts.API.V2.Folders: HTTP.Interface {}
