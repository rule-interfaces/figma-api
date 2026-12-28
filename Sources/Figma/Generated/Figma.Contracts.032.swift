public import Figma_Types
public import Figma_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            func get(_ query: FigmaContracts.API.V1.Payments.Request.GetQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Payments.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Payments: HTTP.Interface {}

extension FigmaContracts.API.V1.Payments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments"
        HTTP.Query.form(FigmaContracts.API.V1.Payments.Request.GetQuery.self)
    }
}

extension FigmaContracts.API.V1.Payments {
    public enum Request {}
}

extension FigmaContracts.API.V1.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pluginPaymentToken: String?
        public var userId: String?
        public var communityFileId: String?
        public var pluginId: String?
        public var widgetId: String?

        public init(pluginPaymentToken: String? = nil, userId: String? = nil, communityFileId: String? = nil, pluginId: String? = nil, widgetId: String? = nil) {
            self.pluginPaymentToken = pluginPaymentToken
            self.userId = userId
            self.communityFileId = communityFileId
            self.pluginId = pluginId
            self.widgetId = widgetId
        }
    }
}

extension FigmaContracts.API.V1.Payments {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Payments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Payments.Reply.Get.Error
        public var meta: Figma.PaymentInformation

        public init(status: Double, meta: Figma.PaymentInformation) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Payments.Reply.Get.Error, meta: Figma.PaymentInformation) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Payments.Reply.Get.Error {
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

extension FigmaContracts.API.V1.Payments.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
