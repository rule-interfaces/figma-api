public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var meta: FigmaContracts.API.V1.Projects.Meta { get }
            var files: FigmaContracts.API.V1.Projects.Files { get }
        }
    }
}

extension FigmaContracts.API.V1.Projects: HTTP.Interface {}
