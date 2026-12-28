public import Figma_Types
public import Figma_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension FigmaContracts.API.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String) async throws(Figma.Failure) -> FigmaContracts.API.V1.Teams.Projects.Reply.List
        }
    }
}

extension FigmaContracts.API.V1.Teams.Projects: HTTP.Interface {}

extension FigmaContracts.API.V1.Teams.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "projects"
    }
}

extension FigmaContracts.API.V1.Teams.Projects {
    public enum Reply {}
}

extension FigmaContracts.API.V1.Teams.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projects: [Figma.Project]

        public init(name: String, projects: [Figma.Project]) {
            self.name = name
            self.projects = projects
        }
    }
}
