public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1` {

    public struct Hue: Sendable, Hashable {

        public let degrees: Double

        public init(_ degrees: Double) throws(Error) {
            guard degrees >= 0 && degrees < 360 else {
                throw Error(value: degrees)
            }
            self.degrees = degrees
        }
    }
}

extension IEC.`61966`.`2`.`1`.Hue {

    public init(normalizing degrees: Double) {
        guard degrees.isFinite else {
            self.degrees = 0
            return
        }
        self.degrees = ((degrees.truncatingRemainder(dividingBy: 360.0)) + 360.0)
            .truncatingRemainder(dividingBy: 360.0)
    }
}
