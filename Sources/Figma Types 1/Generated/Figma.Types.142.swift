import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeAction: Hashable, Sendable, JSON.Coded {
        public let type: Figma.NodeAction.TypeValue
        public var navigation: Figma.NodeAction.Navigation
        @Named("destinationId")
        public var destinationId: String?
        public var transition: Figma.Transition?
        @Named("preserveScrollPosition")
        public var preserveScrollPosition: Bool?
        @Named("overlayRelativePosition")
        public var overlayRelativePosition: Figma.Vector?
        @Named("resetVideoPosition")
        public var resetVideoPosition: Bool?
        @Named("resetScrollPosition")
        public var resetScrollPosition: Bool?
        @Named("resetInteractiveComponents")
        public var resetInteractiveComponents: Bool?

        public init(
            navigation: Figma.NodeAction.Navigation,
            destinationId: String? = nil,
            transition: Figma.Transition? = nil,
            preserveScrollPosition: Bool? = nil,
            overlayRelativePosition: Figma.Vector? = nil,
            resetVideoPosition: Bool? = nil,
            resetScrollPosition: Bool? = nil,
            resetInteractiveComponents: Bool? = nil
        ) {
            self.navigation = navigation
            self.destinationId = destinationId
            self.transition = transition
            self.preserveScrollPosition = preserveScrollPosition
            self.overlayRelativePosition = overlayRelativePosition
            self.resetVideoPosition = resetVideoPosition
            self.resetScrollPosition = resetScrollPosition
            self.resetInteractiveComponents = resetInteractiveComponents
            self.type = .node
        }

        private init(
            type: Figma.NodeAction.TypeValue,
            navigation: Figma.NodeAction.Navigation,
            destinationId: String?,
            transition: Figma.Transition?,
            preserveScrollPosition: Bool?,
            overlayRelativePosition: Figma.Vector?,
            resetVideoPosition: Bool?,
            resetScrollPosition: Bool?,
            resetInteractiveComponents: Bool?
        ) {
            self.type = type
            self.navigation = navigation
            self.destinationId = destinationId
            self.transition = transition
            self.preserveScrollPosition = preserveScrollPosition
            self.overlayRelativePosition = overlayRelativePosition
            self.resetVideoPosition = resetVideoPosition
            self.resetScrollPosition = resetScrollPosition
            self.resetInteractiveComponents = resetInteractiveComponents
        }
    }
}

extension Figma.NodeAction.TypeValue {
    public var description: String { rawValue }
}

extension Figma.NodeAction.Navigation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NAVIGATE": .navigate
            case "SWAP": .swap
            case "OVERLAY": .overlay
            case "SCROLL_TO": .scrollTo
            case "CHANGE_TO": .changeTo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .navigate: "NAVIGATE"
        case .swap: "SWAP"
        case .overlay: "OVERLAY"
        case .scrollTo: "SCROLL_TO"
        case .changeTo: "CHANGE_TO"
        case .other(let value): value
        }
    }
}

extension Figma.NodeAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case node = "NODE"
    }
}

extension Figma.NodeAction {
    public enum Navigation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case navigate
        case swap
        case overlay
        case scrollTo
        case changeTo
        case other(String)
    }
}
