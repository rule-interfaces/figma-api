import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableCodeSyntax: Hashable, Sendable, JSON.Coded {
        @Named("WEB")
        public var web: String?
        @Named("ANDROID")
        public var android: String?
        @Named("iOS")
        public var iOs: String?

        public init(web: String? = nil, android: String? = nil, iOs: String? = nil) {
            self.web = web
            self.android = android
            self.iOs = iOs
        }
    }
}
