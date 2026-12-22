#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC
    import IEC_61966
    import IEC_61966_2_1
    import Testing

    extension Allocations {
        @Test
        func `IEC.61966.2.1.Red.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Red.Error) in
                _ = try IEC.`61966`.`2`.`1`.Red(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Red.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Green.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Green.Error) in
                _ = try IEC.`61966`.`2`.`1`.Green(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Green.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Blue.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Blue.Error) in
                _ = try IEC.`61966`.`2`.`1`.Blue(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Blue.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Hue.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Hue.Error) in
                _ = try IEC.`61966`.`2`.`1`.Hue(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Hue.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Saturation.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Saturation.Error) in
                _ = try IEC.`61966`.`2`.`1`.Saturation(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Saturation.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Lightness.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Lightness.Error) in
                _ = try IEC.`61966`.`2`.`1`.Lightness(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Lightness.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Whiteness.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Whiteness.Error) in
                _ = try IEC.`61966`.`2`.`1`.Whiteness(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Whiteness.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.Blackness.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.Blackness.Error) in
                _ = try IEC.`61966`.`2`.`1`.Blackness(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.Blackness.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

        @Test
        func `IEC.61966.2.1.LinearLight.Error.description`() {
            let error = Self.failure { () throws(IEC.`61966`.`2`.`1`.LinearLight.Error) in
                _ = try IEC.`61966`.`2`.`1`.LinearLight(-1)
            }
            Self.record("IEC.`61966`.`2`.`1`.LinearLight.Error.description", expected: 2) {
                Benchmark.consume(error?.description)
            }
        }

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

        private static func failure<E: Swift.Error>(_ body: () throws(E) -> Void) -> E? {
            do throws(E) {
                try body()
                return nil
            } catch {
                return error
            }
        }
    }
#endif
