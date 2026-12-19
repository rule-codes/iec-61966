public import IEC
public import IEC_61966
import ISO_9899

extension IEC.`61966`.`2`.`1` {

    public struct LinearSRGB: Sendable, Hashable {

        public let r: LinearLight

        public let g: LinearLight

        public let b: LinearLight

        public init(r: LinearLight, g: LinearLight, b: LinearLight) {
            self.r = r
            self.g = g
            self.b = b
        }
    }
}

extension IEC.`61966`.`2`.`1`.LinearSRGB {

    public init(r: Double, g: Double, b: Double) {
        self.r = IEC.`61966`.`2`.`1`.LinearLight(clamping: r)
        self.g = IEC.`61966`.`2`.`1`.LinearLight(clamping: g)
        self.b = IEC.`61966`.`2`.`1`.LinearLight(clamping: b)
    }

    public var encoded: IEC.`61966`.`2`.`1`.SRGB {
        IEC.`61966`.`2`.`1`.SRGB(
            r: r.encoded,
            g: g.encoded,
            b: b.encoded
        )
    }
}
