public import HTTP
public import HTTP_Router_Interface
public import Interface

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiUsage: AiUsage.Interface, Sendable {
        public protocol Interface {
            var daily: FigmaContracts.API.V1.AiUsage.Daily { get }
        }
    }
}

extension FigmaContracts.API.V1.AiUsage: HTTP.Interface {}
