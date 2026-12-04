internal import ASCII
public import IEC

extension IEC.`61966`.`2`.`1` {

    public struct SRGB: Sendable, Hashable {

        public var r: Double {
            didSet { r = Self.normalized(r) }
        }

        public var g: Double {
            didSet { g = Self.normalized(g) }
        }

        public var b: Double {
            didSet { b = Self.normalized(b) }
        }

        public init(red: Red, green: Green, blue: Blue) {
            self.r = red.value
            self.g = green.value
            self.b = blue.value
        }

        public init(r: Double, g: Double, b: Double) {
            self.r = Self.normalized(r)
            self.g = Self.normalized(g)
            self.b = Self.normalized(b)
        }
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {
    static func normalized(_ component: Double) -> Double {
        component.isNaN ? 0 : min(max(component, 0), 1)
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init(gray: Double) {
        self.init(r: gray, g: gray, b: gray)
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public static let black = Self(r: 0, g: 0, b: 0)

    public static let white = Self(r: 1, g: 1, b: 1)

    public static let red = Self(r: 1, g: 0, b: 0)

    public static let green = Self(r: 0, g: 1, b: 0)

    public static let blue = Self(r: 0, g: 0, b: 1)

    public static let cyan = Self(r: 0, g: 1, b: 1)

    public static let magenta = Self(r: 1, g: 0, b: 1)

    public static let yellow = Self(r: 1, g: 1, b: 0)
}

extension IEC.`61966`.`2`.`1`.SRGB {

    /// The colour with each component given as a level over 255; a level outside 0…255 is clamped, as `init(r:g:b:)`
    /// clamps.
    public init(r255 r: some BinaryInteger, g255 g: some BinaryInteger, b255 b: some BinaryInteger) {
        self.init(r: Double(r) / 255.0, g: Double(g) / 255.0, b: Double(b) / 255.0)
    }

    public var r255: Int {
        Int((r * 255).rounded().clamped(to: 0...255))
    }

    public var g255: Int {
        Int((g * 255).rounded().clamped(to: 0...255))
    }

    public var b255: Int {
        Int((b * 255).rounded().clamped(to: 0...255))
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init?(hex: String) {
        var hexString = hex

        while hexString.first?.isWhitespace == true {
            hexString.removeFirst()
        }
        while hexString.last?.isWhitespace == true {
            hexString.removeLast()
        }
        if hexString.hasPrefix("#") {
            hexString.removeFirst()
        }

        guard hexString.allSatisfy({ $0.isHexDigit }), let value = UInt64(hexString, radix: 16) else {
            return nil
        }

        switch hexString.count {
        case 3:
            let r = Double((value >> 8) & 0xF) / 15.0
            let g = Double((value >> 4) & 0xF) / 15.0
            let b = Double(value & 0xF) / 15.0
            self.init(r: r, g: g, b: b)

        case 6:
            let r = Double((value >> 16) & 0xFF) / 255.0
            let g = Double((value >> 8) & 0xFF) / 255.0
            let b = Double(value & 0xFF) / 255.0
            self.init(r: r, g: g, b: b)

        default:
            return nil
        }
    }

    public var hex: String {

        func digit(_ nibble: Int) -> Character {

            guard let code = ASCII.Hexadecimal.code(UInt8(nibble & 0xF), case: .upper) else {
                preconditionFailure("a masked nibble is always a valid hexadecimal digit")
            }
            return Character(UnicodeScalar(code.underlying))
        }
        let r = r255
        let g = g255
        let b = b255
        return "#" + String(digit((r >> 4) & 0xF)) + String(digit(r & 0xF))
            + String(digit((g >> 4) & 0xF)) + String(digit(g & 0xF))
            + String(digit((b >> 4) & 0xF)) + String(digit(b & 0xF))
    }
}

extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        isNaN ? range.lowerBound : min(max(self, range.lowerBound), range.upperBound)
    }
}
