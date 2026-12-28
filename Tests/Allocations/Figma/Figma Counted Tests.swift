#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Email
    import Figma
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Origin of the API`() {
            Self.record("Figma.origin", expected: 1) { Benchmark.consume(Figma.origin) }
        }

        @Test
        func `Replies with links to images`() {
            let images: [Swift.String: Coder::Coder.Text<IETF.RFC.`3986`.URI>] = [:]
            let meta = FigmaContracts.API.V1.Files.Images.Reply.Get.Meta(images: images)
            Self.record("FigmaContracts.API.V1.Files.Images.Reply.Get.Meta.init(images:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Files.Images.Reply.Get.Meta(images: images))
            }
            Self.record("FigmaContracts.API.V1.Files.Images.Reply.Get.init(status:meta:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Files.Images.Reply.Get(status: 200, meta: meta))
            }
            Self.record("FigmaContracts.API.V1.Images.Reply.Get.init(err:images:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Images.Reply.Get(err: .null, images: images))
            }
        }

        @Test
        func `Invitations to a team`() {
            let email: Coder::Coder.Text<Email::Email.Address> = .init(text: "ada@example.com")
            let emails = [email]
            let invites: [FigmaContracts.API.V1.Teams.Reply.Invite.Invites] = []
            let errors: [FigmaContracts.API.V1.Teams.Reply.Invite.Errors] = []
            Self.record("FigmaContracts.API.V1.Teams.Request.Invite.init(emails:role:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Teams.Request.Invite(emails: emails, role: .viewer))
            }
            Self.record("FigmaContracts.API.V1.Teams.Reply.Invite.init(invites:errors:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Teams.Reply.Invite(invites: invites, errors: errors))
            }
            Self.record("FigmaContracts.API.V1.Teams.Reply.Invite.Invites.init(email:role:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Teams.Reply.Invite.Invites(email: email, role: .viewer))
            }
            Self.record("FigmaContracts.API.V1.Teams.Reply.Invite.Errors.init(email:error:)", expected: 0) {
                Benchmark.consume(FigmaContracts.API.V1.Teams.Reply.Invite.Errors(email: email, error: "Refused"))
            }
        }

        @Test
        func `Invitation through the chain of calls`() {
            let team = Figma.Path(
                Figma.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: []) })
            ).v1.team("1")
            let emails: [Coder::Coder.Text<Email::Email.Address>] = [.init(text: "ada@example.com")]
            Self.record("Figma.Path.V1.Team.invite(emails:role:)", expected: 20) {
                do throws(Figma.Failure) {
                    Benchmark.consume(try await team.invite(emails: emails, role: .viewer))
                } catch {}
            }
        }
    }
#endif
