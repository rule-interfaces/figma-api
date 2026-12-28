import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    public enum ConnectorEndpoint: Hashable, Sendable, JSON.Coded {
        indirect case position(Figma.ConnectorEndpoint.Position)
        indirect case magnet(Figma.ConnectorEndpoint.Magnet)
        case other(JSON)
    }
}

extension Figma.ConnectorEndpoint.Magnet.MagnetValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "TOP": .top
            case "BOTTOM": .bottom
            case "LEFT": .left
            case "RIGHT": .right
            case "CENTER": .center
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .top: "TOP"
        case .bottom: "BOTTOM"
        case .left: "LEFT"
        case .right: "RIGHT"
        case .center: "CENTER"
        case .other(let value): value
        }
    }
}

extension Figma.ConnectorEndpoint.Magnet {
    public enum MagnetValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case top
        case bottom
        case left
        case right
        case center
        case other(String)
    }
}

extension Figma.ConnectorEndpoint {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .position(try Figma.ConnectorEndpoint.Position.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .magnet(try Figma.ConnectorEndpoint.Magnet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .position(let value): try Figma.ConnectorEndpoint.Position.coder.json(value)
                case .magnet(let value): try Figma.ConnectorEndpoint.Magnet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.ConnectorEndpoint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Position: Hashable, Sendable, JSON.Coded {
        @Named("endpointNodeId")
        public var endpointNodeId: String?
        public var position: Figma.Vector?

        public init(endpointNodeId: String? = nil, position: Figma.Vector? = nil) {
            self.endpointNodeId = endpointNodeId
            self.position = position
        }
    }
}

extension Figma.ConnectorEndpoint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Magnet: Hashable, Sendable, JSON.Coded {
        @Named("endpointNodeId")
        public var endpointNodeId: String?
        public var magnet: Figma.ConnectorEndpoint.Magnet.MagnetValue?

        public init(endpointNodeId: String? = nil, magnet: Figma.ConnectorEndpoint.Magnet.MagnetValue? = nil) {
            self.endpointNodeId = endpointNodeId
            self.magnet = magnet
        }
    }
}
