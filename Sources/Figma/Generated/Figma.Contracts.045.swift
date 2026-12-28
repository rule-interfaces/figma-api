public import Figma_Types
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
    public struct Oembed: Oembed.Interface, Sendable {
        public protocol Interface {
            func get(_ query: FigmaContracts.API.V1.Oembed.Request.GetQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Oembed.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Oembed: HTTP.Interface {}

extension FigmaContracts.API.V1.Oembed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/oembed"
        HTTP.Query.form(FigmaContracts.API.V1.Oembed.Request.GetQuery.self)
    }
}

extension FigmaContracts.API.V1.Oembed {
    public enum Request {}
}

extension FigmaContracts.API.V1.Oembed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var url: String
        public var maxwidth: Int64?
        public var maxheight: Int64?

        public init(url: String, maxwidth: Int64? = nil, maxheight: Int64? = nil) {
            self.url = url
            self.maxwidth = maxwidth
            self.maxheight = maxheight
        }
    }
}

extension FigmaContracts.API.V1.Oembed {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Oembed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var type: String
        public var title: String
        public var url: String
        public var providerName: String
        public var providerUrl: String
        public var cacheAge: Int64
        public var width: Int64
        public var height: Int64
        public var html: String
        public var key: String?
        public var isPublishedSite: Bool?
        public var folderName: String?
        public var thumbnailUrl: String?
        public var thumbnailWidth: Int64?
        public var thumbnailHeight: Int64?

        public init(
            version: String,
            type: String,
            title: String,
            url: String,
            providerName: String,
            providerUrl: String,
            cacheAge: Int64,
            width: Int64,
            height: Int64,
            html: String,
            key: String? = nil,
            isPublishedSite: Bool? = nil,
            folderName: String? = nil,
            thumbnailUrl: String? = nil,
            thumbnailWidth: Int64? = nil,
            thumbnailHeight: Int64? = nil
        ) {
            self.version = version
            self.type = type
            self.title = title
            self.url = url
            self.providerName = providerName
            self.providerUrl = providerUrl
            self.cacheAge = cacheAge
            self.width = width
            self.height = height
            self.html = html
            self.key = key
            self.isPublishedSite = isPublishedSite
            self.folderName = folderName
            self.thumbnailUrl = thumbnailUrl
            self.thumbnailWidth = thumbnailWidth
            self.thumbnailHeight = thumbnailHeight
        }
    }
}
