public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.Saturation {

    public struct Error: Swift::Error, Sendable, CustomStringConvertible {
        public let value: Double
    }
}

extension IEC.`61966`.`2`.`1`.Saturation.Error {
    public static let validRange: ClosedRange<Double> = 0...1

    public var description: String {
        "Saturation value \(value) is out of valid range \(Self.validRange)"
    }
}
