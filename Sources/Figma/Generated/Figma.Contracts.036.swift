public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V1.Analytics.Libraries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Component: Component.Interface, Sendable {
        public protocol Interface {
            var actions: FigmaContracts.API.V1.Analytics.Libraries.Component.Actions { get }
            var usages: FigmaContracts.API.V1.Analytics.Libraries.Component.Usages { get }
        }
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries.Component: HTTP.Interface {}
