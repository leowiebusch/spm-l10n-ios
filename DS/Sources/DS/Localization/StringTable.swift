import Foundation

/// Uma tabela `.strings` do design system, exposta como propriedades tipadas.
///
/// Para criar os textos de um componente, conforme este protocolo e declare uma
/// propriedade (ou função, se houver argumentos) por texto:
///
/// ```swift
/// struct ButtonStrings: StringTable {
///     static let table = "Button"
///     var source: any TextSource = BundleTextSource()
///
///     var loading: String { text("loading") }
///     func count(_ total: Int) -> String { text("count", total) }
/// }
/// ```
protocol StringTable: Sendable {
    /// Nome do arquivo `.strings`, sem extensão. Deve ser único em todo o pacote.
    static var table: String { get }

    /// Origem dos textos. Troque nos testes para não depender do bundle.
    var source: any TextSource { get }
}

extension StringTable {
    /// - Parameters:
    ///   - key: chave no `.strings`. Deve ser um literal, para o teste de sincronia enxergá-la.
    ///   - arguments: valores para `%@`, `%d`… na ordem em que aparecem (use `%1$@` para reordenar).
    func text(_ key: String, _ arguments: any CVarArg & Sendable...) -> String {
        let format = source.string(forKey: key, table: Self.table)
        guard !arguments.isEmpty else { return format }
        return String(format: format, locale: .current, arguments: arguments)
    }
}
