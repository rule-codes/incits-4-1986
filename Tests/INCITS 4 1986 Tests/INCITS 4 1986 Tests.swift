import INCITS_4_1986
import Testing

@Suite
struct `INCITS 4 1986 Tests` {
    @Test
    func `the old path names the same type as the new one`() {
        #expect(INCITS.`4-1986`.ASCII<String>.self == INCITS.`4`.ASCII<String>.self)
    }
}
