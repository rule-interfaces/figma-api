public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperLog: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var timestamp: String
        public var action: Figma.DeveloperLogAction
        public var actor: Figma.DeveloperLogActor
        public var resource: Figma.DeveloperLogResource
        public var context: Figma.DeveloperLogContext

        public init(uuid: String, timestamp: String, action: Figma.DeveloperLogAction, actor: Figma.DeveloperLogActor, resource: Figma.DeveloperLogResource, context: Figma.DeveloperLogContext) {
            self.uuid = uuid
            self.timestamp = timestamp
            self.action = action
            self.actor = actor
            self.resource = resource
            self.context = context
        }
    }
}
