public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperLogActor: Hashable, Sendable, JSON.Coded {
        public var tokenName: String
        public var tokenType: Figma.DeveloperLogActor.TokenType
        public var userId: String?
        public var userName: String?
        public var userEmail: String?

        public init(tokenName: String, tokenType: Figma.DeveloperLogActor.TokenType, userId: String? = nil, userName: String? = nil, userEmail: String? = nil) {
            self.tokenName = tokenName
            self.tokenType = tokenType
            self.userId = userId
            self.userName = userName
            self.userEmail = userEmail
        }
    }
}

extension Figma.DeveloperLogActor.TokenType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "developer_token": .developerToken
            case "plan_access_token": .planAccessToken
            case "oauth_token": .oauthToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developerToken: "developer_token"
        case .planAccessToken: "plan_access_token"
        case .oauthToken: "oauth_token"
        case .other(let value): value
        }
    }
}

extension Figma.DeveloperLogActor {
    public enum TokenType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerToken
        case planAccessToken
        case oauthToken
        case other(String)
    }
}
