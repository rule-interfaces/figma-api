public import JSON
public import JSON_Macros

extension Figma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperLogContext: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var city: String?
        public var countryRegion: String?
        public var country: String?

        public init(ipAddress: String, city: String? = nil, countryRegion: String? = nil, country: String? = nil) {
            self.ipAddress = ipAddress
            self.city = city
            self.countryRegion = countryRegion
            self.country = country
        }
    }
}
