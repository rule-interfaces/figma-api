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

extension FigmaContracts.API.V1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            var local: FigmaContracts.API.V1.Files.Variables.Local { get }
            var published: FigmaContracts.API.V1.Files.Variables.Published { get }
            func update(fileKey: String, _ request: FigmaContracts.API.V1.Files.Variables.Request.Update) async throws(Figma.Failure) -> FigmaContracts.API.V1.Files.Variables.Reply.Update
        }
    }
}

extension FigmaContracts.API.V1.Files.Variables: HTTP.Interface {}

extension FigmaContracts.API.V1.Files.Variables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        \.fileKey
        "variables"
        HTTP.Body.json(FigmaContracts.API.V1.Files.Variables.Request.Update.self)
    }
}

extension FigmaContracts.API.V1.Files.Variables {
    public enum Request {}
}

extension FigmaContracts.API.V1.Files.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("variableCollections")
        public var variableCollections: [Figma.VariableCollectionChange]?
        @Named("variableModes")
        public var variableModes: [Figma.VariableModeChange]?
        public var variables: [Figma.VariableChange]?
        @Named("variableModeValues")
        public var variableModeValues: [Figma.VariableModeValue]?

        public init(
            variableCollections: [Figma.VariableCollectionChange]? = nil,
            variableModes: [Figma.VariableModeChange]? = nil,
            variables: [Figma.VariableChange]? = nil,
            variableModeValues: [Figma.VariableModeValue]? = nil
        ) {
            self.variableCollections = variableCollections
            self.variableModes = variableModes
            self.variables = variables
            self.variableModeValues = variableModeValues
        }
    }
}

extension FigmaContracts.API.V1.Files.Variables {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Files.Variables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Files.Variables.Reply.Update.Error
        public var meta: FigmaContracts.API.V1.Files.Variables.Reply.Update.Meta

        public init(status: Double, meta: FigmaContracts.API.V1.Files.Variables.Reply.Update.Meta) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Files.Variables.Reply.Update.Error, meta: FigmaContracts.API.V1.Files.Variables.Reply.Update.Meta) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Files.Variables.Reply.Update.Error {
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

extension FigmaContracts.API.V1.Files.Variables.Reply.Update {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.Files.Variables.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("tempIdToRealId")
        public var tempIdToRealId: [String: String]

        public init(tempIdToRealId: [String: String]) {
            self.tempIdToRealId = tempIdToRealId
        }
    }
}
