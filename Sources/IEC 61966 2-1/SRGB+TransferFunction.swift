public import IEC
public import IEC_61966
import ISO_9899

extension IEC.`61966`.`2`.`1` {

    public struct LinearLight: Sendable, Hashable {

        public let value: Double

        public init(_ value: Double) throws(Error) {
            guard value >= 0 && value <= 1 else {
                throw Error(value: value)
            }
            self.value = value
        }
    }
}

extension IEC.`61966`.`2`.`1`.LinearLight {

    public init(clamping value: Double) {
        self.value = value.isNaN ? 0 : min(max(value, 0), 1)
    }
}

extension IEC.`61966`.`2`.`1`.LinearLight {

    public var encoded: Double { IEC.`61966`.`2`.`1`.SRGB.TransferFunction.encoded(value) }
}

extension IEC.`61966`.`2`.`1`.Red {

    public var linear: IEC.`61966`.`2`.`1`.LinearLight {
        IEC.`61966`.`2`.`1`.LinearLight(clamping: IEC.`61966`.`2`.`1`.SRGB.TransferFunction.linear(value))
    }
}

extension IEC.`61966`.`2`.`1`.Green {

    public var linear: IEC.`61966`.`2`.`1`.LinearLight {
        IEC.`61966`.`2`.`1`.LinearLight(clamping: IEC.`61966`.`2`.`1`.SRGB.TransferFunction.linear(value))
    }
}

extension IEC.`61966`.`2`.`1`.Blue {

    public var linear: IEC.`61966`.`2`.`1`.LinearLight {
        IEC.`61966`.`2`.`1`.LinearLight(clamping: IEC.`61966`.`2`.`1`.SRGB.TransferFunction.linear(value))
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public var linear: IEC.`61966`.`2`.`1`.LinearSRGB {
        IEC.`61966`.`2`.`1`.LinearSRGB(
            r: IEC.`61966`.`2`.`1`.Red(clamping: r).linear,
            g: IEC.`61966`.`2`.`1`.Green(clamping: g).linear,
            b: IEC.`61966`.`2`.`1`.Blue(clamping: b).linear
        )
    }

    public init(_ linear: IEC.`61966`.`2`.`1`.LinearSRGB) {
        self.r = linear.r.encoded
        self.g = linear.g.encoded
        self.b = linear.b.encoded
    }
}
