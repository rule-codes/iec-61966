public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.Hue {

    public struct Error: Swift::Error, Sendable, CustomStringConvertible {
        public let value: Double
    }
}

extension IEC.`61966`.`2`.`1`.Hue.Error {
    public static let validRange: Range<Double> = 0..<360

    public var description: String {
        "Hue value \(value) is out of valid range \(Self.validRange)"
    }
}
