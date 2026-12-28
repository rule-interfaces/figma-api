public import Coder
public import Figma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension FigmaContracts.API.V1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func get(fileKey: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Images.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Files.Images: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "images"
    }
}

extension FigmaContracts.API.V1.Files.Images {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let error: FigmaContracts.API.V1.Files.Images.Reply.Get.Error
        public var status: Double
        public var meta: FigmaContracts.API.V1.Files.Images.Reply.Get.Meta

        public init(status: Double, meta: FigmaContracts.API.V1.Files.Images.Reply.Get.Meta) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(error: FigmaContracts.API.V1.Files.Images.Reply.Get.Error, status: Double, meta: FigmaContracts.API.V1.Files.Images.Reply.Get.Meta) {
            self.error = error
            self.status = status
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Files.Images.Reply.Get.Error {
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

extension FigmaContracts.API.V1.Files.Images.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.Files.Images.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var images: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]

        public init(images: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]) {
            self.images = images
        }
    }
}
