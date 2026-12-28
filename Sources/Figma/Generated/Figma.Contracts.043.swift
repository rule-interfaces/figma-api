public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Libraries: Libraries.Interface, Sendable {
        public protocol Interface {
            var component: FigmaContracts.API.V1.Analytics.Libraries.Component { get }
            var style: FigmaContracts.API.V1.Analytics.Libraries.Style { get }
            var variable: FigmaContracts.API.V1.Analytics.Libraries.Variable { get }
        }
    }
}

extension FigmaContracts.API.V1.Analytics.Libraries: HTTP.Interface {}
