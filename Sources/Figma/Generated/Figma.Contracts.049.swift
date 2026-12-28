public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var folders: FigmaContracts.API.V2.Teams.Folders { get }
            var webhooks: FigmaContracts.API.V2.Teams.Webhooks { get }
        }
    }
}

extension FigmaContracts.API.V2.Teams: HTTP.Interface {}
