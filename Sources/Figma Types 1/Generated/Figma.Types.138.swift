import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    public enum UpdateMediaRuntimeAction: Hashable, Sendable, JSON.Coded {
        indirect case updateMediaRuntime(Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime)
        indirect case amountToSkip(Figma.UpdateMediaRuntimeAction.AmountToSkip)
        indirect case newTimestamp(Figma.UpdateMediaRuntimeAction.NewTimestamp)
        case other(JSON)
    }
}

extension Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.TypeValue {
    public var description: String { rawValue }
}

extension Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.MediaAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLAY": .play
            case "PAUSE": .pause
            case "TOGGLE_PLAY_PAUSE": .togglePlayPause
            case "MUTE": .mute
            case "UNMUTE": .unmute
            case "TOGGLE_MUTE_UNMUTE": .toggleMuteUnmute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .play: "PLAY"
        case .pause: "PAUSE"
        case .togglePlayPause: "TOGGLE_PLAY_PAUSE"
        case .mute: "MUTE"
        case .unmute: "UNMUTE"
        case .toggleMuteUnmute: "TOGGLE_MUTE_UNMUTE"
        case .other(let value): value
        }
    }
}

extension Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateMediaRuntime = "UPDATE_MEDIA_RUNTIME"
    }
}

extension Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime {
    public enum MediaAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case play
        case pause
        case togglePlayPause
        case mute
        case unmute
        case toggleMuteUnmute
        case other(String)
    }
}

extension Figma.UpdateMediaRuntimeAction.AmountToSkip.TypeValue {
    public var description: String { rawValue }
}

extension Figma.UpdateMediaRuntimeAction.AmountToSkip.MediaAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_FORWARD": .skipForward
            case "SKIP_BACKWARD": .skipBackward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipForward: "SKIP_FORWARD"
        case .skipBackward: "SKIP_BACKWARD"
        case .other(let value): value
        }
    }
}

extension Figma.UpdateMediaRuntimeAction.AmountToSkip {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateMediaRuntime = "UPDATE_MEDIA_RUNTIME"
    }
}

extension Figma.UpdateMediaRuntimeAction.AmountToSkip {
    public enum MediaAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipForward
        case skipBackward
        case other(String)
    }
}

extension Figma.UpdateMediaRuntimeAction.NewTimestamp.TypeValue {
    public var description: String { rawValue }
}

extension Figma.UpdateMediaRuntimeAction.NewTimestamp.MediaAction {
    public var description: String { rawValue }
}

extension Figma.UpdateMediaRuntimeAction.NewTimestamp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateMediaRuntime = "UPDATE_MEDIA_RUNTIME"
    }
}

extension Figma.UpdateMediaRuntimeAction.NewTimestamp {
    public enum MediaAction: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipTo = "SKIP_TO"
    }
}

extension Figma.UpdateMediaRuntimeAction {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("UPDATE_MEDIA_RUNTIME") && json["mediaAction"] == .string("SKIP_TO") {
                    return .newTimestamp(try Figma.UpdateMediaRuntimeAction.NewTimestamp.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("UPDATE_MEDIA_RUNTIME") {
                    do throws(JSON.Error) {
                        return .amountToSkip(try Figma.UpdateMediaRuntimeAction.AmountToSkip.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("UPDATE_MEDIA_RUNTIME") { return .updateMediaRuntime(try Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateMediaRuntime(let value): try Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.coder.json(value)
                case .amountToSkip(let value): try Figma.UpdateMediaRuntimeAction.AmountToSkip.coder.json(value)
                case .newTimestamp(let value): try Figma.UpdateMediaRuntimeAction.NewTimestamp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Figma.UpdateMediaRuntimeAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMediaRuntime: Hashable, Sendable, JSON.Coded {
        public let type: Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.TypeValue
        @Named("mediaAction")
        public var mediaAction: Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.MediaAction
        @Named("destinationId")
        public var destinationId: String?

        public init(mediaAction: Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.MediaAction, destinationId: String? = nil) {
            self.mediaAction = mediaAction
            self.destinationId = destinationId
            self.type = .updateMediaRuntime
        }

        private init(type: Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.TypeValue, mediaAction: Figma.UpdateMediaRuntimeAction.UpdateMediaRuntime.MediaAction, destinationId: String?) {
            self.type = type
            self.mediaAction = mediaAction
            self.destinationId = destinationId
        }
    }
}

extension Figma.UpdateMediaRuntimeAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountToSkip: Hashable, Sendable, JSON.Coded {
        public let type: Figma.UpdateMediaRuntimeAction.AmountToSkip.TypeValue
        @Named("mediaAction")
        public var mediaAction: Figma.UpdateMediaRuntimeAction.AmountToSkip.MediaAction
        @Named("amountToSkip")
        public var amountToSkip: Double
        @Named("destinationId")
        public var destinationId: String?

        public init(mediaAction: Figma.UpdateMediaRuntimeAction.AmountToSkip.MediaAction, amountToSkip: Double, destinationId: String? = nil) {
            self.mediaAction = mediaAction
            self.amountToSkip = amountToSkip
            self.destinationId = destinationId
            self.type = .updateMediaRuntime
        }

        private init(type: Figma.UpdateMediaRuntimeAction.AmountToSkip.TypeValue, mediaAction: Figma.UpdateMediaRuntimeAction.AmountToSkip.MediaAction, amountToSkip: Double, destinationId: String?) {
            self.type = type
            self.mediaAction = mediaAction
            self.amountToSkip = amountToSkip
            self.destinationId = destinationId
        }
    }
}

extension Figma.UpdateMediaRuntimeAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewTimestamp: Hashable, Sendable, JSON.Coded {
        public let type: Figma.UpdateMediaRuntimeAction.NewTimestamp.TypeValue
        @Named("mediaAction")
        public let mediaAction: Figma.UpdateMediaRuntimeAction.NewTimestamp.MediaAction
        @Named("newTimestamp")
        public var newTimestamp: Double
        @Named("destinationId")
        public var destinationId: String?

        public init(newTimestamp: Double, destinationId: String? = nil) {
            self.newTimestamp = newTimestamp
            self.destinationId = destinationId
            self.type = .updateMediaRuntime
            self.mediaAction = .skipTo
        }

        private init(type: Figma.UpdateMediaRuntimeAction.NewTimestamp.TypeValue, mediaAction: Figma.UpdateMediaRuntimeAction.NewTimestamp.MediaAction, newTimestamp: Double, destinationId: String?) {
            self.type = type
            self.mediaAction = mediaAction
            self.newTimestamp = newTimestamp
            self.destinationId = destinationId
        }
    }
}
