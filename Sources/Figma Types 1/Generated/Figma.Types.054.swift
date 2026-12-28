import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrameInfo: Hashable, Sendable, JSON.Coded {
        @Named("pageId")
        public var pageId: String
        @Named("pageName")
        public var pageName: String
        @Named("nodeId")
        public var nodeId: String?
        public var name: String?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("containingStateGroup")
        public var containingStateGroup: Figma.FrameInfo.ContainingStateGroup?
        @Named("containingComponentSet")
        public var containingComponentSet: Figma.FrameInfo.ContainingComponentSet?

        public init(
            pageId: String,
            pageName: String,
            nodeId: String? = nil,
            name: String? = nil,
            backgroundColor: String? = nil,
            containingStateGroup: Figma.FrameInfo.ContainingStateGroup? = nil,
            containingComponentSet: Figma.FrameInfo.ContainingComponentSet? = nil
        ) {
            self.pageId = pageId
            self.pageName = pageName
            self.nodeId = nodeId
            self.name = name
            self.backgroundColor = backgroundColor
            self.containingStateGroup = containingStateGroup
            self.containingComponentSet = containingComponentSet
        }
    }
}

extension Figma.FrameInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainingStateGroup: Hashable, Sendable, JSON.Coded {
        @Named("nodeId")
        public var nodeId: String?
        public var name: String?

        public init(nodeId: String? = nil, name: String? = nil) {
            self.nodeId = nodeId
            self.name = name
        }
    }
}

extension Figma.FrameInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainingComponentSet: Hashable, Sendable, JSON.Coded {
        @Named("nodeId")
        public var nodeId: String?
        public var name: String?

        public init(nodeId: String? = nil, name: String? = nil) {
            self.nodeId = nodeId
            self.name = name
        }
    }
}
