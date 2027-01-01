public import Coder
public import Figma_Types
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension FigmaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func get(fileKey: String, _ query: FigmaContracts.API.V1.Images.Request.GetQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Images.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Images: HTTP.Interface {}

extension FigmaContracts.API.V1.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/images"
        \.fileKey
        HTTP.Query.form(FigmaContracts.API.V1.Images.Request.GetQuery.self)
    }
}

extension FigmaContracts.API.V1.Images {
    public enum Request {}
}

extension FigmaContracts.API.V1.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: String
        public var version: String?
        public var scale: Double?
        public var format: FigmaContracts.API.V1.Images.Request.GetQuery.Format?
        public var svgOutlineText: Bool?
        public var svgIncludeId: Bool?
        public var svgIncludeNodeId: Bool?
        public var svgSimplifyStroke: Bool?
        public var contentsOnly: Bool?
        public var useAbsoluteBounds: Bool?

        public init(
            ids: String,
            version: String? = nil,
            scale: Double? = nil,
            format: FigmaContracts.API.V1.Images.Request.GetQuery.Format? = nil,
            svgOutlineText: Bool? = nil,
            svgIncludeId: Bool? = nil,
            svgIncludeNodeId: Bool? = nil,
            svgSimplifyStroke: Bool? = nil,
            contentsOnly: Bool? = nil,
            useAbsoluteBounds: Bool? = nil
        ) {
            self.ids = ids
            self.version = version
            self.scale = scale
            self.format = format
            self.svgOutlineText = svgOutlineText
            self.svgIncludeId = svgIncludeId
            self.svgIncludeNodeId = svgIncludeNodeId
            self.svgSimplifyStroke = svgSimplifyStroke
            self.contentsOnly = contentsOnly
            self.useAbsoluteBounds = useAbsoluteBounds
        }
    }
}

extension FigmaContracts.API.V1.Images {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var err: JSON
        public var images: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>?]

        public init(err: JSON, images: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>?]) {
            self.err = err
            self.images = images
        }
    }
}

extension FigmaContracts.API.V1.Images.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension FigmaContracts.API.V1.Images.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case jpg
        case png
        case svg
        case pdf
    }
}
