#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import Figma
    import JSON
    import Testing

    extension Allocations {
        static func read(_ bytes: borrowing Swift.Span<Byte>) {
            do throws(JSON.Error) {
                var input = JSON.Span.Stream(bytes)
                Benchmark.consume(try Figma.Comment.ClientMeta.coder.parse(&input))
            } catch {}
        }

        @Test
        func `A choice read from JSON`() {
            let bytes = #"{"x":1,"y":2}"#.utf8.map(Byte.init(bitPattern:))
            Self.record("Figma.Alternatives.parse(_:)", expected: 13) { Self.read(bytes.span) }
        }
    }
#endif
