import Coder_Macros
public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlotSettings: Hashable, Sendable, JSON.Coded {
        @Named("stretchChildOnInsert")
        public var stretchChildOnInsert: Bool?
        @Named("displayEmptyByDefault")
        public var displayEmptyByDefault: Bool?
        @Named("minChildren")
        public var minChildren: Int64?
        @Named("maxChildren")
        public var maxChildren: Int64?
        @Named("allowPreferredValuesOnly")
        public var allowPreferredValuesOnly: Bool?

        public init(stretchChildOnInsert: Bool? = nil, displayEmptyByDefault: Bool? = nil, minChildren: Int64? = nil, maxChildren: Int64? = nil, allowPreferredValuesOnly: Bool? = nil) {
            self.stretchChildOnInsert = stretchChildOnInsert
            self.displayEmptyByDefault = displayEmptyByDefault
            self.minChildren = minChildren
            self.maxChildren = maxChildren
            self.allowPreferredValuesOnly = allowPreferredValuesOnly
        }
    }
}
