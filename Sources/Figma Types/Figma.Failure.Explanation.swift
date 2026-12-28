import Coder_Macros
public import Figma_Types_1
public import JSON
public import JSON_Macros

extension Figma.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var err: String?
        public var message: String?

        public init(err: String? = nil, message: String? = nil) {
            self.err = err
            self.message = message
        }
    }
}

extension Figma.Failure.Explanation {
    public var reason: String? { err ?? message }
}
