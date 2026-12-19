public import IEC
public import IEC_61966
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
    public static func linear(_ encoded: Double) -> Double {
        guard encoded > threshold else { return encoded / linearSlope }
        return ISO.`9899`.Math.pow((encoded + offset) / (1 + offset), gamma)
    }

    public static func encoded(_ linear: Double) -> Double {
        guard linear > linearThreshold else { return linearSlope * linear }
        return (1 + offset) * ISO.`9899`.Math.pow(linear, 1.0 / gamma) - offset
    }

    public static func linear(_ encoded: Float) -> Float {
        Float(linear(Double(encoded)))
    }

    public static func encoded(_ linear: Float) -> Float {
        Float(encoded(Double(linear)))
    }
}
