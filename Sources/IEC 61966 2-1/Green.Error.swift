public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.Green {

    public struct Error: Swift::Error, Sendable, CustomStringConvertible {
        public let value: Double
    }
}

extension IEC.`61966`.`2`.`1`.Green.Error {
    public static let validRange: ClosedRange<Double> = 0...1

    public var description: String {
        "Green channel value \(value) is out of valid range \(Self.validRange)"
    }
}
