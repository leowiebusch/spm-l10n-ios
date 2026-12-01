import Foundation

/// Lê os textos de um `Bundle`. Chave ausente devolve a própria chave.
struct BundleTextSource: TextSource {
    let bundle: Bundle

    init(bundle: Bundle = .designSystem) {
        self.bundle = bundle
    }

    func string(forKey key: String, table: String) -> String {
        bundle.localizedString(forKey: key, value: key, table: table)
    }
}

extension Bundle {
    /// Bundle de recursos do pacote DS.
    static var designSystem: Bundle { .module }
}
