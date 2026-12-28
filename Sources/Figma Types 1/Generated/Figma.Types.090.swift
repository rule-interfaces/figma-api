public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportSetting: Hashable, Sendable, JSON.Coded {
        public var suffix: String
        public var format: Figma.ExportSetting.Format
        public var constraint: Figma.Constraint

        public init(suffix: String, format: Figma.ExportSetting.Format, constraint: Figma.Constraint) {
            self.suffix = suffix
            self.format = format
            self.constraint = constraint
        }
    }
}

extension Figma.ExportSetting.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JPG": .jpg
            case "PNG": .png
            case "SVG": .svg
            case "PDF": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jpg: "JPG"
        case .png: "PNG"
        case .svg: "SVG"
        case .pdf: "PDF"
        case .other(let value): value
        }
    }
}

extension Figma.ExportSetting {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jpg
        case png
        case svg
        case pdf
        case other(String)
    }
}
