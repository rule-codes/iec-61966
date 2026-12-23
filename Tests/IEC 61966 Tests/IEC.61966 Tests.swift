import IEC
import IEC_61966
import Testing

@Suite
struct `IEC.61966 Tests` {
    @Test
    func `the module of the standard gives its namespace at its path`() {
        #expect(MemoryLayout<IEC.`61966`>.size == 0)
    }
}
