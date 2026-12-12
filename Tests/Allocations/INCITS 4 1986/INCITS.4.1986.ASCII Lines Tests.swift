#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import INCITS_4_1986
    import Testing

    extension Allocations {
        @Test
        func `INCITS.4.1986.ASCII.lines() makes one array of lines and one array per line`() {
            let text: [ASCII::ASCII.Code] = [.a, .lf, .b]
            Self.record("INCITS.`4`.`1986`.ASCII.lines()", expected: 3) {
                Benchmark.consume(INCITS.`4`.`1986`.ASCII(text).lines())
            }
        }
    }
#endif
