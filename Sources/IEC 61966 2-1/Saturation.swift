public import IEC

extension IEC.`61966`.`2`.`1` {

    public struct Saturation: Sendable, Hashable {

        public let value: Double

        public init(_ value: Double) throws(Error) {
            guard value >= 0 && value <= 1 else {
                throw Error(value: value)
            }
            self.value = value
        }

        public init(percent: Double) throws(Error) {
            try self.init(percent / 100.0)
        }
    }
}

extension IEC.`61966`.`2`.`1`.Saturation: CustomStringConvertible {
    public var description: String {
        "\(value * 100)%"
    }
}

extension IEC.`61966`.`2`.`1`.Saturation {

    public init(clamping value: Double) {
        self.value = value.isNaN ? 0 : min(max(value, 0), 1)
    }
}

@available(*, deprecated, message: "rewrite: IEC.`61966`.Saturation")
public typealias Saturation = IEC.`61966`.`2`.`1`.Saturation
