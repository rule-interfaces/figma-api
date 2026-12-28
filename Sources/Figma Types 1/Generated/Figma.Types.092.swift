public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interaction: Hashable, Sendable, JSON.Coded {
        public var trigger: Figma.Trigger?
        public var actions: [Figma.Action]?

        public init(trigger: Figma.Trigger? = nil, actions: [Figma.Action]? = nil) {
            self.trigger = trigger
            self.actions = actions
        }
    }
}
