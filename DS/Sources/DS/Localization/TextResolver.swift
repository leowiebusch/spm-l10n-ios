import Foundation

/// Resolve `LocalizedText` de um catálogo em `String`.
struct TextResolver<Catalog: TextCatalog>: Sendable {
    private let source: any TextSource

    init(source: any TextSource = BundleTextSource()) {
        self.source = source
    }

    func callAsFunction(_ text: LocalizedText<Catalog>) -> String {
        let format = source.string(forKey: text.key, table: Catalog.table)
        guard !text.arguments.isEmpty else { return format }
        return String(format: format, locale: .current, arguments: text.arguments)
    }
}
