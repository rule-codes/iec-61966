public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.SRGB.Level {

    @usableFromInline
    enum Table {}
}

extension IEC.`61966`.`2`.`1`.SRGB.Level.Table {

    @usableFromInline
    static let double = IEC.`61966`.`2`.`1`.SRGB.Level.Bucket<Double>.all { plain($0) }

    @usableFromInline
    static let float = IEC.`61966`.`2`.`1`.SRGB.Level.Bucket<Float>.all { plain(Double($0)) }

    @usableFromInline
    static let linear: [Double] = (0...255).map { level in
        IEC.`61966`.`2`.`1`.SRGB.TransferFunction.linear(Double(level) / 255)
    }

    @usableFromInline
    static let single: [Float] = linear.map { Float($0) }

    static func plain(_ linear: Double) -> UInt8 {
        let scaled = (IEC.`61966`.`2`.`1`.SRGB.TransferFunction.encoded(linear) * 255).rounded()
        guard scaled >= 0 else { return 0 }
        guard scaled < 255 else { return 255 }
        return UInt8(scaled)
    }
}
