import Byte
public import Coder
public import Figma_Types_1
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Figma.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Figma.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Figma.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Figma.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Figma.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Figma.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: explanation?.reason)
    }

    public func serialize(_ output: Figma.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard let reason else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try Figma.Failure.Explanation.coder.serialize(Figma.Failure.Explanation(message: reason))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension Figma.Failure.Refusal: Swift.Equatable {}
extension Figma.Failure.Refusal: Swift.Hashable {}
