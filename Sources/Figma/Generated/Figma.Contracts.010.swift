import Coder_Macros
public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1.Files.Variables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Local: Local.Interface, Sendable {
        public protocol Interface {
            func get(fileKey: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Variables.Local.Reply.Get
        }
    }
}

extension FigmaContracts.API.V1.Files.Variables.Local: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Variables.Local.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileKey
        "variables/local"
    }
}

extension FigmaContracts.API.V1.Files.Variables.Local {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Variables.Local.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Error
        public var meta: FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Meta

        public init(status: Double, meta: FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Meta) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Error, meta: FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Meta) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Files.Variables.Local.Reply.Get.Error {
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

extension FigmaContracts.API.V1.Files.Variables.Local.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.Files.Variables.Local.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var variables: [String: Figma.LocalVariable]
        @Named("variableCollections")
        public var variableCollections: [String: Figma.LocalVariableCollection]

        public init(variables: [String: Figma.LocalVariable], variableCollections: [String: Figma.LocalVariableCollection]) {
            self.variables = variables
            self.variableCollections = variableCollections
        }
    }
}
