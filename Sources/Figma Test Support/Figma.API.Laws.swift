public import Figma
public import HTTP
public import HTTP_Router
import HTTP_Router_Interface

extension Figma.API {
    public enum Laws {}
}

extension Figma.API.Laws {
    public static func reads(_ call: Figma.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Figma.API.router)
    }
}
