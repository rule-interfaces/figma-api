public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalBlock: Hashable, Sendable, JSON.Coded {
        public var actions: [Figma.Action]
        public var condition: Figma.VariableData?

        public init(actions: [Figma.Action], condition: Figma.VariableData? = nil) {
            self.actions = actions
            self.condition = condition
        }
    }
}
