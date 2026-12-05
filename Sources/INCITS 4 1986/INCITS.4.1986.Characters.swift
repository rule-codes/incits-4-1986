extension INCITS.`4`.`1986` {

    /// The ASCII whitespace of Swift `Character` values: `Set<Character>.ascii`.
    public enum Characters {}
}

extension INCITS.`4`.`1986`.Characters {

    public static let whitespaces: Set<Character> = {
        var set = Set(
            INCITS.`4`.`1986`.whitespaces.map {
                Character(UnicodeScalar($0.underlying))
            }
        )
        set.insert(Character("\r\n"))
        return set
    }()

    /// Whether every byte of the character's UTF-8 form is ASCII whitespace.
    ///
    /// A non-ASCII scalar has only bytes of 0x80 and above in UTF-8, so it is never whitespace.
    public static func isWhitespace(_ char: Character) -> Bool {
        char.utf8.allSatisfy { byte in
            byte < 0x80 && INCITS.`4`.`1986`.whitespaces.contains(.init(byte))
        }
    }
}
