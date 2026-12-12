#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC_61966_Pixel
    import Pixel
    import Testing

    extension Allocations {
        @Test
        func `Pixel.BGRA.init(linear:green:blue:alpha:)`() {
            Self.record("Pixel::Pixel.BGRA.init(linear:green:blue:alpha:)", expected: 0) {
                Benchmark.consume(Pixel::Pixel.BGRA(linear: 0.5, green: 0.25, blue: 1, alpha: 0.75))
            }
        }

        @Test
        func `Pixel.BGRA.linear(_:)`() {
            Self.record("Pixel::Pixel.BGRA.linear(_:)", expected: 0) {
                Benchmark.consume(Pixel::Pixel.BGRA.linear(128))
            }
        }
    }
#endif
