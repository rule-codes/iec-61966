public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.SRGB {

    public enum Level {}
}

extension IEC.`61966`.`2`.`1`.SRGB.Level {

    @inlinable
    public static func encoded(_ linear: Double) -> UInt8 {
        guard linear >= Self.Bucket<Double>.lowest else { return 0 }
        guard linear < 1 else { return 255 }
        let bucket = Self.Table.double[Int(truncatingIfNeeded: linear.bitPattern >> 44) &- 258_560]
        return linear >= bucket.threshold ? bucket.level &+ 1 : bucket.level
    }

    @inlinable
    public static func encoded(_ linear: Float) -> UInt8 {
        guard linear >= Self.Bucket<Float>.lowest else { return 0 }
        guard linear < 1 else { return 255 }
        let bucket = Self.Table.float[Int(truncatingIfNeeded: linear.bitPattern >> 15) &- 29_184]
        return linear >= bucket.threshold ? bucket.level &+ 1 : bucket.level
    }

    @inlinable
    public static func linear(_ level: UInt8) -> Double {
        Self.Table.linear[Int(level)]
    }

    @inlinable
    public static func linear(_ level: UInt8) -> Float {
        Self.Table.single[Int(level)]
    }
}
