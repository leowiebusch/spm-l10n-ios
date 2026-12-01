/// Um texto localizável: uma chave de um catálogo, com seus argumentos de formatação.
struct LocalizedText<Catalog: TextCatalog>: Sendable {
    let key: String
    let arguments: [any CVarArg & Sendable]

    init(_ key: String, _ arguments: any CVarArg & Sendable...) {
        self.key = key
        self.arguments = arguments
    }
}
