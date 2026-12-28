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

extension FigmaContracts.API.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComponentSets: ComponentSets.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: FigmaContracts.API.V1.Teams.ComponentSets.Request.ListQuery) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.ComponentSets.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.Teams.ComponentSets: HTTP.Interface {}

extension FigmaContracts.API.V1.Teams.ComponentSets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "component_sets"
        HTTP.Query.form(FigmaContracts.API.V1.Teams.ComponentSets.Request.ListQuery.self)
    }
}

extension FigmaContracts.API.V1.Teams.ComponentSets {
    public enum Request {}
}

extension FigmaContracts.API.V1.Teams.ComponentSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Double?
        public var after: Double?
        public var before: Double?

        public init(pageSize: Double? = nil, after: Double? = nil, before: Double? = nil) {
            self.pageSize = pageSize
            self.after = after
            self.before = before
        }
    }
}

extension FigmaContracts.API.V1.Teams.ComponentSets {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Teams.ComponentSets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public let error: FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Error
        public var meta: FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Meta

        public init(status: Double, meta: FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Meta) {
            self.status = status
            self.meta = meta
            self.error = .`false`
        }

        private init(status: Double, error: FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Error, meta: FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Meta) {
            self.status = status
            self.error = error
            self.meta = meta
        }
    }
}

extension FigmaContracts.API.V1.Teams.ComponentSets.Reply.List.Error {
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

extension FigmaContracts.API.V1.Teams.ComponentSets.Reply.List {
    public enum Error: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension FigmaContracts.API.V1.Teams.ComponentSets.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var componentSets: [Figma.PublishedComponentSet]
        public var cursor: Figma.ResponseCursor?

        public init(componentSets: [Figma.PublishedComponentSet], cursor: Figma.ResponseCursor? = nil) {
            self.componentSets = componentSets
            self.cursor = cursor
        }
    }
}
