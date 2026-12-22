#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC
    import IEC_61966
    import IEC_61966_2_1
    import Testing

    extension Allocations {
        @Test
        func `IEC.61966.2.1.SRGB.Level.linear(_: UInt8)`() {
            Self.record("IEC.`61966`.`2`.`1`.SRGB.Level.linear(_: UInt8)", expected: 0) {
                let double: Double = IEC.`61966`.`2`.`1`.SRGB.Level.linear(128)
                let float: Float = IEC.`61966`.`2`.`1`.SRGB.Level.linear(128)
                Benchmark.consume(double)
                Benchmark.consume(float)
            }
        }

        @Test
        func `IEC.61966.2.1.SRGB.init(r255:g255:b255:)`() {
            Self.record("IEC.`61966`.`2`.`1`.SRGB.init(r255:g255:b255:)", expected: 0) {
                Benchmark.consume(IEC.`61966`.`2`.`1`.SRGB(r255: 255, g255: 128, b255: 0))
            }
        }
    }
#endif
