public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1` {

    public struct Saturation: Sendable, Hashable {

        public let value: Double

        public init(_ value: Double) throws(Error) {
            guard value >= 0 && value <= 1 else {
                throw Error(value: value)
            }
            self.value = value
        }
    }
}

extension IEC.`61966`.`2`.`1`.Saturation {

    public init(clamping value: Double) {
        self.value = value.isNaN ? 0 : min(max(value, 0), 1)
    }
}
