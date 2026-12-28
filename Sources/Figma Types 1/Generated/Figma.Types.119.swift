import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlotContentId: Hashable, Sendable, JSON.Coded {
        public var guid: Figma.SlotContentId.Guid

        public init(guid: Figma.SlotContentId.Guid) {
            self.guid = guid
        }
    }
}

extension Figma.SlotContentId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guid: Hashable, Sendable, JSON.Coded {
        @Named("sessionID")
        public var sessionId: Int64
        @Named("localID")
        public var localId: Int64

        public init(sessionId: Int64, localId: Int64) {
            self.sessionId = sessionId
            self.localId = localId
        }
    }
}
