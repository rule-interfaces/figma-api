public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: FigmaContracts.API.V1 { get }
            var v2: FigmaContracts.API.V2 { get }
        }
    }
}

extension FigmaContracts.API: HTTP.Interface {}
