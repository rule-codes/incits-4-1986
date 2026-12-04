import Standard_Library_Extensions

extension Set {

    public static var ascii: INCITS.`4`.`1986`.Characters.Type {
        INCITS.`4`.`1986`.Characters.self
    }

    @available(*, deprecated, renamed: "ascii")
    public typealias ASCII = INCITS.`4`.`1986`.Characters
}

extension Set where Element == ASCII::ASCII.Code {

    public static var whitespaces: Set<ASCII::ASCII.Code> { INCITS.`4`.`1986`.whitespaces }
}
