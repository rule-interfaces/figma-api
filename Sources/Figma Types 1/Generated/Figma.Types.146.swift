import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expression: Hashable, Sendable, JSON.Coded {
        @Named("expressionFunction")
        public var expressionFunction: Figma.Expression.ExpressionFunction
        @Named("expressionArguments")
        public var expressionArguments: [Figma.VariableData]

        public init(expressionFunction: Figma.Expression.ExpressionFunction, expressionArguments: [Figma.VariableData]) {
            self.expressionFunction = expressionFunction
            self.expressionArguments = expressionArguments
        }
    }
}

extension Figma.Expression.ExpressionFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADDITION": .addition
            case "SUBTRACTION": .subtraction
            case "MULTIPLICATION": .multiplication
            case "DIVISION": .division
            case "EQUALS": .equals
            case "NOT_EQUAL": .notEqual
            case "LESS_THAN": .lessThan
            case "LESS_THAN_OR_EQUAL": .lessThanOrEqual
            case "GREATER_THAN": .greaterThan
            case "GREATER_THAN_OR_EQUAL": .greaterThanOrEqual
            case "AND": .and
            case "OR": .or
            case "VAR_MODE_LOOKUP": .varModeLookup
            case "NEGATE": .negate
            case "NOT": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addition: "ADDITION"
        case .subtraction: "SUBTRACTION"
        case .multiplication: "MULTIPLICATION"
        case .division: "DIVISION"
        case .equals: "EQUALS"
        case .notEqual: "NOT_EQUAL"
        case .lessThan: "LESS_THAN"
        case .lessThanOrEqual: "LESS_THAN_OR_EQUAL"
        case .greaterThan: "GREATER_THAN"
        case .greaterThanOrEqual: "GREATER_THAN_OR_EQUAL"
        case .and: "AND"
        case .or: "OR"
        case .varModeLookup: "VAR_MODE_LOOKUP"
        case .negate: "NEGATE"
        case .not: "NOT"
        case .other(let value): value
        }
    }
}

extension Figma.Expression {
    public enum ExpressionFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addition
        case subtraction
        case multiplication
        case division
        case equals
        case notEqual
        case lessThan
        case lessThanOrEqual
        case greaterThan
        case greaterThanOrEqual
        case and
        case or
        case varModeLookup
        case negate
        case not
        case other(String)
    }
}
