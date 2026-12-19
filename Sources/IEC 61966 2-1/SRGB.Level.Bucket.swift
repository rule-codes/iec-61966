public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.SRGB.Level {

    @usableFromInline
    struct Bucket<Value: BinaryFloatingPoint & Sendable>: Sendable {

        @usableFromInline
        let threshold: Value

        @usableFromInline
        let level: UInt8
    }
}

extension IEC.`61966`.`2`.`1`.SRGB.Level.Bucket {

    @usableFromInline
    static var lowest: Value { 0x1p-13 }

    static func all(_ level: (Value) -> UInt8) -> [Self] {
        var buckets: [Self] = []
        buckets.reserveCapacity(13 * 256)
        for exponent in (-13 ... -1) {
            let binade = Value(sign: .plus, exponent: Value.Exponent(exponent), significand: 1)
            for step in (0..<256) {
                let start = binade * (1 + Value(step) / 256)
                let last = (binade * (1 + Value(step + 1) / 256)).nextDown
                buckets.append(Self(start: start, last: last, level))
            }
        }
        return buckets
    }

    init(start: Value, last: Value, _ level: (Value) -> UInt8) {
        let first = level(start)
        guard level(last) != first else {
            self.init(threshold: .infinity, level: first)
            return
        }
        precondition(level(last) == first + 1, "a bucket holds one threshold at most")
        var below = start
        var above = last
        while below.nextUp < above {
            let middle = below + (above - below) / 2
            if level(middle) > first { above = middle } else { below = middle }
        }
        self.init(threshold: above, level: first)
    }
}
