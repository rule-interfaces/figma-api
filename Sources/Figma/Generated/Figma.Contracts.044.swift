public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var libraries: FigmaContracts.API.V1.Analytics.Libraries { get }
        }
    }
}

extension FigmaContracts.API.V1.Analytics: HTTP.Interface {}
