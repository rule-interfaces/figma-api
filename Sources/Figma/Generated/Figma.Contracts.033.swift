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
    public struct DevResources: DevResources.Interface, Sendable {
        public protocol Interface {
            func create(_ request: FigmaContracts.API.V1.DevResources.Request.Create) async throws(Figma.Failure) -> FigmaContracts.API.V1.DevResources.Reply.Create
            func update(_ request: FigmaContracts.API.V1.DevResources.Request.Update) async throws(Figma.Failure) -> FigmaContracts.API.V1.DevResources.Reply.Update
        }
    }
}

extension FigmaContracts.API.V1.DevResources: HTTP.Interface {}

extension FigmaContracts.API.V1.DevResources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dev_resources"
        HTTP.Body.json(FigmaContracts.API.V1.DevResources.Request.Create.self)
    }
}

extension FigmaContracts.API.V1.DevResources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/dev_resources"
        HTTP.Body.json(FigmaContracts.API.V1.DevResources.Request.Update.self)
    }
}

extension FigmaContracts.API.V1.DevResources {
    public enum Request {}
}

extension FigmaContracts.API.V1.DevResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var devResources: [FigmaContracts.API.V1.DevResources.Request.Create.DevResources]

        public init(devResources: [FigmaContracts.API.V1.DevResources.Request.Create.DevResources]) {
            self.devResources = devResources
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var devResources: [FigmaContracts.API.V1.DevResources.Request.Update.DevResources]

        public init(devResources: [FigmaContracts.API.V1.DevResources.Request.Update.DevResources]) {
            self.devResources = devResources
        }
    }
}

extension FigmaContracts.API.V1.DevResources {
    public enum Reply {}
}

extension FigmaContracts.API.V1.DevResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var linksCreated: [Figma.DevResource]
        public var errors: [FigmaContracts.API.V1.DevResources.Reply.Create.Errors]?

        public init(linksCreated: [Figma.DevResource], errors: [FigmaContracts.API.V1.DevResources.Reply.Create.Errors]? = nil) {
            self.linksCreated = linksCreated
            self.errors = errors
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var linksUpdated: [Figma.DevResource]?
        public var errors: [FigmaContracts.API.V1.DevResources.Reply.Update.Errors]?

        public init(linksUpdated: [Figma.DevResource]? = nil, errors: [FigmaContracts.API.V1.DevResources.Reply.Update.Errors]? = nil) {
            self.linksUpdated = linksUpdated
            self.errors = errors
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevResources: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var fileKey: String
        public var nodeId: String

        public init(name: String, url: String, fileKey: String, nodeId: String) {
            self.name = name
            self.url = url
            self.fileKey = fileKey
            self.nodeId = nodeId
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var fileKey: String?
        public var nodeId: String?

        public init(error: String, fileKey: String? = nil, nodeId: String? = nil) {
            self.error = error
            self.fileKey = fileKey
            self.nodeId = nodeId
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevResources: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var url: String?

        public init(id: String, name: String? = nil, url: String? = nil) {
            self.id = id
            self.name = name
            self.url = url
        }
    }
}

extension FigmaContracts.API.V1.DevResources.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var id: String?

        public init(error: String, id: String? = nil) {
            self.error = error
            self.id = id
        }
    }
}
