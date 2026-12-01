/// Origem dos textos. Permite trocar o bundle por outra fonte (overrides, testes).
protocol TextSource: Sendable {
    func string(forKey key: String, table: String) -> String
}
