import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalAction: Hashable, Sendable, JSON.Coded {
        public let type: Figma.ConditionalAction.TypeValue
        @Named("conditionalBlocks")
        public var conditionalBlocks: [Figma.ConditionalBlock]

        public init(conditionalBlocks: [Figma.ConditionalBlock]) {
            self.conditionalBlocks = conditionalBlocks
            self.type = .conditional
        }

        private init(type: Figma.ConditionalAction.TypeValue, conditionalBlocks: [Figma.ConditionalBlock]) {
            self.type = type
            self.conditionalBlocks = conditionalBlocks
        }
    }
}

extension Figma.ConditionalAction.TypeValue {
    public var description: String { rawValue }
}

extension Figma.ConditionalAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditional = "CONDITIONAL"
    }
}
