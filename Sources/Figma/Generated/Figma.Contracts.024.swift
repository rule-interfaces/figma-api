public import Figma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Figma.Failure) -> FigmaContracts.API.V1.Me.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Me: HTTP.Interface {}

extension FigmaContracts.API.V1.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/me"
    }
}

extension FigmaContracts.API.V1.Me {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Me.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var handle: String
        public var imgUrl: String
        public var email: String

        public init(id: String, handle: String, imgUrl: String, email: String) {
            self.id = id
            self.handle = handle
            self.imgUrl = imgUrl
            self.email = email
        }
    }
}
