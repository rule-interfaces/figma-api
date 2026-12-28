public import Figma_Types_1
public import Figma_Types_2
public import JSON

extension Figma {
    public enum Node: Hashable, Sendable, JSON.Coded {
        indirect case booleanOperationNode(Figma.BooleanOperationNode)
        indirect case componentNode(Figma.ComponentNode)
        indirect case componentSetNode(Figma.ComponentSetNode)
        indirect case connectorNode(Figma.ConnectorNode)
        indirect case ellipseNode(Figma.EllipseNode)
        indirect case embedNode(Figma.EmbedNode)
        indirect case frameNode(Figma.FrameNode)
        indirect case groupNode(Figma.GroupNode)
        indirect case instanceNode(Figma.InstanceNode)
        indirect case lineNode(Figma.LineNode)
        indirect case linkUnfurlNode(Figma.LinkUnfurlNode)
        indirect case rectangleNode(Figma.RectangleNode)
        indirect case regularPolygonNode(Figma.RegularPolygonNode)
        indirect case sectionNode(Figma.SectionNode)
        indirect case shapeWithTextNode(Figma.ShapeWithTextNode)
        indirect case sliceNode(Figma.SliceNode)
        indirect case starNode(Figma.StarNode)
        indirect case stickyNode(Figma.StickyNode)
        indirect case tableNode(Figma.TableNode)
        indirect case tableCellNode(Figma.TableCellNode)
        indirect case textNode(Figma.TextNode)
        indirect case textPathNode(Figma.TextPathNode)
        indirect case transformGroupNode(Figma.TransformGroupNode)
        indirect case vectorNode(Figma.VectorNode)
        indirect case washiTapeNode(Figma.WashiTapeNode)
        indirect case widgetNode(Figma.WidgetNode)
        indirect case documentNode(Figma.DocumentNode)
        indirect case canvasNode(Figma.CanvasNode)
        case other(JSON)
    }
}

extension Figma.Node {
    public static var coder: Figma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TEXT") { return .textNode(try Figma.TextNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CONNECTOR") { return .connectorNode(try Figma.ConnectorNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TEXT_PATH") { return .textPathNode(try Figma.TextPathNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("INSTANCE") { return .instanceNode(try Figma.InstanceNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BOOLEAN_OPERATION") { return .booleanOperationNode(try Figma.BooleanOperationNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("COMPONENT") { return .componentNode(try Figma.ComponentNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("COMPONENT_SET") { return .componentSetNode(try Figma.ComponentSetNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("FRAME") { return .frameNode(try Figma.FrameNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GROUP") { return .groupNode(try Figma.GroupNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SHAPE_WITH_TEXT") { return .shapeWithTextNode(try Figma.ShapeWithTextNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TRANSFORM_GROUP") { return .transformGroupNode(try Figma.TransformGroupNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ELLIPSE") { return .ellipseNode(try Figma.EllipseNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("STICKY") { return .stickyNode(try Figma.StickyNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CANVAS") { return .canvasNode(try Figma.CanvasNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LINE") { return .lineNode(try Figma.LineNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("RECTANGLE") { return .rectangleNode(try Figma.RectangleNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("REGULAR_POLYGON") { return .regularPolygonNode(try Figma.RegularPolygonNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SECTION") { return .sectionNode(try Figma.SectionNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("STAR") { return .starNode(try Figma.StarNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TABLE") { return .tableNode(try Figma.TableNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VECTOR") { return .vectorNode(try Figma.VectorNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("WASHI_TAPE") { return .washiTapeNode(try Figma.WashiTapeNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TABLE_CELL") { return .tableCellNode(try Figma.TableCellNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("WIDGET") { return .widgetNode(try Figma.WidgetNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DOCUMENT") { return .documentNode(try Figma.DocumentNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("EMBED") { return .embedNode(try Figma.EmbedNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LINK_UNFURL") { return .linkUnfurlNode(try Figma.LinkUnfurlNode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SLICE") { return .sliceNode(try Figma.SliceNode.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .booleanOperationNode(let value): try Figma.BooleanOperationNode.coder.json(value)
                case .componentNode(let value): try Figma.ComponentNode.coder.json(value)
                case .componentSetNode(let value): try Figma.ComponentSetNode.coder.json(value)
                case .connectorNode(let value): try Figma.ConnectorNode.coder.json(value)
                case .ellipseNode(let value): try Figma.EllipseNode.coder.json(value)
                case .embedNode(let value): try Figma.EmbedNode.coder.json(value)
                case .frameNode(let value): try Figma.FrameNode.coder.json(value)
                case .groupNode(let value): try Figma.GroupNode.coder.json(value)
                case .instanceNode(let value): try Figma.InstanceNode.coder.json(value)
                case .lineNode(let value): try Figma.LineNode.coder.json(value)
                case .linkUnfurlNode(let value): try Figma.LinkUnfurlNode.coder.json(value)
                case .rectangleNode(let value): try Figma.RectangleNode.coder.json(value)
                case .regularPolygonNode(let value): try Figma.RegularPolygonNode.coder.json(value)
                case .sectionNode(let value): try Figma.SectionNode.coder.json(value)
                case .shapeWithTextNode(let value): try Figma.ShapeWithTextNode.coder.json(value)
                case .sliceNode(let value): try Figma.SliceNode.coder.json(value)
                case .starNode(let value): try Figma.StarNode.coder.json(value)
                case .stickyNode(let value): try Figma.StickyNode.coder.json(value)
                case .tableNode(let value): try Figma.TableNode.coder.json(value)
                case .tableCellNode(let value): try Figma.TableCellNode.coder.json(value)
                case .textNode(let value): try Figma.TextNode.coder.json(value)
                case .textPathNode(let value): try Figma.TextPathNode.coder.json(value)
                case .transformGroupNode(let value): try Figma.TransformGroupNode.coder.json(value)
                case .vectorNode(let value): try Figma.VectorNode.coder.json(value)
                case .washiTapeNode(let value): try Figma.WashiTapeNode.coder.json(value)
                case .widgetNode(let value): try Figma.WidgetNode.coder.json(value)
                case .documentNode(let value): try Figma.DocumentNode.coder.json(value)
                case .canvasNode(let value): try Figma.CanvasNode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
