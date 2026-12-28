#if HTTPClient
    public import Figma
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Figma {
        public static func client(token: Figma.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(Figma.origin)
                .header(IETF.RFC.`9110`.Field(name: Figma.Token.field, value: try .init(token.description)))
        }

        public static func client(accessToken: Figma.OAuth.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: accessToken.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(Figma.origin).bearer(bearer)
        }
    }
#endif
