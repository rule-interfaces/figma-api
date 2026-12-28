public import Figma_Types
public import IETF_RFC_3986

extension Figma {
    public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.figma.com") }
}
