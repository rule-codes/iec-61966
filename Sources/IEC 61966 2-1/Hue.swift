public import IEC

extension IEC.`61966`.`2`.`1` {

    public struct Hue: Sendable, Hashable {

        public let degrees: Double

        public init(_ degrees: Double) throws(Error) {
            guard degrees >= 0 && degrees < 360 else {
                throw Error(value: degrees)
            }
            self.degrees = degrees
        }

        public init(turns: Double) throws(Error) {
            try self.init(turns * 360.0)
        }

        public init(radians: Double) throws(Error) {
            try self.init(radians * 180.0 / .pi)
        }

        public init(gradians: Double) throws(Error) {
            try self.init(gradians * 0.9)
        }
    }
}

extension IEC.`61966`.`2`.`1`.Hue: CustomStringConvertible {
    public var description: String {
        "\(degrees)°"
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

@available(*, deprecated, message: "rewrite: IEC.`61966`.Hue")
public typealias Hue = IEC.`61966`.`2`.`1`.Hue
