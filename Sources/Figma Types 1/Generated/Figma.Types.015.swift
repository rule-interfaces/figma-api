public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishedVariable: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscribedId: String
        public var name: String
        public var key: String
        @Named("variableCollectionId")
        public var variableCollectionId: String
        @Named("resolvedDataType")
        public var resolvedDataType: Figma.PublishedVariable.ResolvedDataType
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            subscribedId: String,
            name: String,
            key: String,
            variableCollectionId: String,
            resolvedDataType: Figma.PublishedVariable.ResolvedDataType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.subscribedId = subscribedId
            self.name = name
            self.key = key
            self.variableCollectionId = variableCollectionId
            self.resolvedDataType = resolvedDataType
            self.updatedAt = updatedAt
        }
    }
}

extension Figma.PublishedVariable.ResolvedDataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOLEAN": .boolean
            case "FLOAT": .float
            case "STRING": .string
            case "COLOR": .color
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "BOOLEAN"
        case .float: "FLOAT"
        case .string: "STRING"
        case .color: "COLOR"
        case .other(let value): value
        }
    }
}

extension Figma.PublishedVariable {
    public enum ResolvedDataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case float
        case string
        case color
        case other(String)
    }
}
