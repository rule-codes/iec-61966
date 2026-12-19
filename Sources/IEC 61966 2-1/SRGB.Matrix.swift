public import IEC
public import IEC_61966

extension IEC.`61966`.`2`.`1`.SRGB {

    public enum Matrix {}
}

extension IEC.`61966`.`2`.`1`.SRGB.Matrix {

    public static let forward: [[Double]] = [
        [3.2406, -1.5372, -0.4986],
        [-0.9689, 1.8758, 0.0415],
        [0.0557, -0.2040, 1.0570],
    ]

    public static let reverse: [[Double]] = [
        [0.4124, 0.3576, 0.1805],
        [0.2126, 0.7152, 0.0722],
        [0.0193, 0.1192, 0.9505],
    ]
}
