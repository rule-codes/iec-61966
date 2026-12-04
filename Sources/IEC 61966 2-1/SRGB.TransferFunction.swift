public import IEC
import ISO_9899

extension IEC.`61966`.`2`.`1`.SRGB {

    public enum TransferFunction {}
}

extension IEC.`61966`.`2`.`1`.SRGB.TransferFunction {
    public static let threshold: Double = 0.04045

    public static let linearThreshold: Double = 0.0031308

    public static let linearSlope: Double = 12.92

    public static let gamma: Double = 2.4

    public static let offset: Double = 0.055
}

extension IEC.`61966`.`2`.`1`.SRGB.TransferFunction {
    /// The linear light of an encoded component: the component over 12.92 up to the threshold, and a
    /// power of 2.4 above it. Nothing is clamped, so a component outside 0…1 follows the same two pieces.
    public static func linear(_ encoded: Double) -> Double {
        guard encoded > threshold else { return encoded / linearSlope }
        return ISO.`9899`.Math.pow((encoded + offset) / (1 + offset), gamma)
    }

    /// The encoded component of a linear light: 12.92 times it up to the linear threshold, and a root
    /// of 2.4 above it. Nothing is clamped.
    public static func encoded(_ linear: Double) -> Double {
        guard linear > linearThreshold else { return linearSlope * linear }
        return (1 + offset) * ISO.`9899`.Math.pow(linear, 1.0 / gamma) - offset
    }

    /// `linear(_:)` for buffers of `Float` components: the double-precision function of the component, rounded
    /// to single. It is worked in double precision because a single-precision power is not the same number on
    /// every platform's C library, and its exponent is not 2.4.
    public static func linear(_ encoded: Float) -> Float {
        Float(linear(Double(encoded)))
    }

    /// `encoded(_:)` for buffers of `Float` components: the double-precision function of the component, rounded
    /// to single.
    public static func encoded(_ linear: Float) -> Float {
        Float(encoded(Double(linear)))
    }
}
