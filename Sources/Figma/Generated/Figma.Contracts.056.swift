public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var teams: FigmaContracts.API.V2.Teams { get }
            var folders: FigmaContracts.API.V2.Folders { get }
            var webhooks: FigmaContracts.API.V2.Webhooks { get }
        }
    }
}

extension FigmaContracts.API.V2: HTTP.Interface {}
