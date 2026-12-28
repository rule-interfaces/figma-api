public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenURLAction: Hashable, Sendable, JSON.Coded {
        public let type: Figma.OpenURLAction.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: Figma.OpenURLAction.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension Figma.OpenURLAction.TypeValue {
    public var description: String { rawValue }
}

extension Figma.OpenURLAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url = "URL"
    }
}
