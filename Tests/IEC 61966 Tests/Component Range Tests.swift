import IEC
import IEC_61966
import IEC_61966_2_1
import Testing

enum `Component Range Tests` {}

extension `Component Range Tests` {
    @Suite
    struct `Checked components` {
        private typealias Space = IEC.`61966`.`2`.`1`

        @Test
        func `a hue keeps degrees below a full turn and rejects the rest`() throws {
            #expect(try Space.Hue(0).degrees == 0)
            #expect(try Space.Hue(359).degrees == 359)
            for value in [-1.0, 360, Double.nan] {
                #expect(throws: Space.Hue.Error.self) { try Space.Hue(value) }
            }
        }

        @Test
        func `a fraction keeps 0 and 1 and rejects what lies outside`() throws {
            #expect(try Space.Saturation(1).value == 1)
            #expect(try Space.Lightness(0).value == 0)
            #expect(try Space.Whiteness(1).value == 1)
            #expect(try Space.Blackness(0).value == 0)
            for value in [-0.001, 1.001, Double.nan] {
                #expect(throws: Space.Saturation.Error.self) { try Space.Saturation(value) }
                #expect(throws: Space.Lightness.Error.self) { try Space.Lightness(value) }
                #expect(throws: Space.Whiteness.Error.self) { try Space.Whiteness(value) }
                #expect(throws: Space.Blackness.Error.self) { try Space.Blackness(value) }
            }
        }
    }
}

extension `Component Range Tests` {
    @Suite
    struct `Hue, whiteness and blackness` {
        private typealias Space = IEC.`61966`.`2`.`1`

        @Test
        func `whiteness and blackness mix into the pure hue`() throws {
            let hue = try Space.Hue(0)
            let pure = Space.SRGB(
                hue: hue,
                whiteness: Space.Whiteness(clamping: 0),
                blackness: Space.Blackness(clamping: -1)
            )
            #expect(pure == Space.SRGB.red)

            let tint = Space.SRGB(
                hue: hue,
                whiteness: Space.Whiteness(clamping: 0.5),
                blackness: Space.Blackness(clamping: 0)
            )
            #expect(tint == Space.SRGB(r: 1, g: 0.5, b: 0.5))
        }

        @Test
        func `whiteness and blackness that sum past one give their ratio as a gray`() {
            let gray = Space.SRGB(
                hue: Space.Hue(normalizing: 120),
                whiteness: Space.Whiteness(clamping: 2),
                blackness: Space.Blackness(clamping: 1)
            )
            #expect(gray == Space.SRGB(gray: 0.5))
        }
    }
}

extension `Component Range Tests` {
    @Suite
    struct `Linear light colours` {
        private typealias Space = IEC.`61966`.`2`.`1`

        @Test
        func `linear components outside the range are clamped`() {
            let clamped = Space.LinearSRGB(r: -1, g: 0.5, b: 2)
            let checked = Space.LinearSRGB(
                r: Space.LinearLight(clamping: 0),
                g: Space.LinearLight(clamping: 0.5),
                b: Space.LinearLight(clamping: 1)
            )
            #expect(clamped == checked)
        }

        @Test
        func `a colour survives the way to linear light and back`() {
            let original = Space.SRGB(r: 0.8, g: 0.4, b: 0.02)
            for back in [original.linear.encoded, Space.SRGB(original.linear)] {
                #expect(abs(back.r - original.r) < 1e-12)
                #expect(abs(back.g - original.g) < 1e-12)
                #expect(abs(back.b - original.b) < 1e-12)
            }
        }
    }
}
