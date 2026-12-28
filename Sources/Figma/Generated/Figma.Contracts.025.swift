public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Components: Components.Interface, Sendable {
        public protocol Interface {
            func get(key: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Components.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Components: HTTP.Interface {}

extension FigmaContracts.API.V1.Components.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/components"
        \.key
    }
}

extension FigmaContracts.API.V1.Components {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Components.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Components.Reply.Get.Error
        public var meta: Figma.PublishedComponent

        public init(status: Double, meta: Figma.PublishedComponent) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Components.Reply.Get.Error, meta: Figma.PublishedComponent) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Components.Reply.Get.Error {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension FigmaContracts.API.V1.Components.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
