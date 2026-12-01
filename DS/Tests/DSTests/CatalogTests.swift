import Foundation
import Testing
@testable import DS

private let bundle = Bundle.designSystem

// MARK: - Fonte de verdade do código

/// Tabela declarada no Swift e as chaves que o código usa.
private struct DeclaredCatalog {
    let file: String
    let table: String
    let keys: [String]
    /// Chamadas `text(...)` cuja chave não é um literal — o scanner não consegue enxergá-las.
    let nonLiteralCalls: Int
}

/// Lê os tipos `StringTable` em `Sources/DS`. Convenção: um arquivo por tabela, com
/// `static let table = "..."` e as chaves como literais em `text("chave"...)`.
private enum SourceScanner {
    static func declaredCatalogs() -> [DeclaredCatalog] {
        swiftFiles().compactMap(catalog(from:))
    }

    private static var sourcesDirectory: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent() // DSTests
            .deletingLastPathComponent() // Tests
            .deletingLastPathComponent() // DS (raiz do pacote)
            .appending(path: "Sources/DS")
    }

    private static func swiftFiles() -> [URL] {
        let enumerator = FileManager.default.enumerator(at: sourcesDirectory, includingPropertiesForKeys: nil)
        return (enumerator?.allObjects as? [URL] ?? []).filter { $0.pathExtension == "swift" }
    }

    /// Conteúdo do arquivo sem linhas de comentário (exemplos em `///` ou código comentado).
    private static func codeOnly(_ file: URL) -> String? {
        try? String(contentsOf: file, encoding: .utf8)
            .split(separator: "\n", omittingEmptySubsequences: false)
            .filter { !$0.drop(while: \.isWhitespace).hasPrefix("//") }
            .joined(separator: "\n")
    }

    private static func catalog(from file: URL) -> DeclaredCatalog? {
        guard let source = codeOnly(file),
              source.contains(": StringTable"),
              let table = source.firstMatch(of: /static let table = "([^"]+)"/)?.1
        else { return nil }
        let keys = source.matches(of: /\btext\("([^"]+)"/).map { String($0.1) }
        let calls = source.matches(of: /\btext\(/).count
        return DeclaredCatalog(file: file.lastPathComponent, table: String(table), keys: keys, nonLiteralCalls: calls - keys.count)
    }
}

// MARK: - Fonte de verdade dos recursos

private enum Resources {
    static func tables(in localization: String) -> Set<String> {
        let urls = bundle.urls(forResourcesWithExtension: "strings", subdirectory: nil, localization: localization) ?? []
        return Set(urls.map { $0.deletingPathExtension().lastPathComponent })
    }

    static func keys(table: String, in localization: String) -> Set<String> {
        guard let path = bundle.path(forResource: table, ofType: "strings", inDirectory: nil, forLocalization: localization),
              let dictionary = NSDictionary(contentsOfFile: path) as? [String: String]
        else { return [] }
        return Set(dictionary.keys)
    }
}

// MARK: - Testes

@Suite("Sincronia entre código e .strings")
struct CatalogTests {
    private let catalogs = SourceScanner.declaredCatalogs()

    @Test("O scanner encontra catálogos e o bundle tem idiomas")
    func sanity() {
        #expect(!catalogs.isEmpty, "Nenhum StringTable encontrado — o scanner quebrou?")
        #expect(!bundle.localizations.isEmpty)
    }

    @Test("Toda chave do código existe no .strings, e toda chave do .strings é usada no código")
    func keysAreInSync() {
        for catalog in catalogs {
            for localization in bundle.localizations {
                report(catalog, in: localization)
            }
        }
    }

    @Test("Toda tabela .strings tem um catálogo, e todo catálogo tem sua tabela")
    func tablesAreInSync() {
        let declared = Set(catalogs.map(\.table))
        for localization in bundle.localizations {
            let files = Resources.tables(in: localization)
            for table in declared.subtracting(files) { Issue.record("Catálogo '\(table)' sem \(table).strings em [\(localization)]") }
            for table in files.subtracting(declared) { Issue.record("\(table).strings [\(localization)] sem catálogo no código") }
        }
    }

    @Test("Toda chave passada a text(...) é um literal")
    func keysAreLiterals() {
        for catalog in catalogs where catalog.nonLiteralCalls > 0 {
            Issue.record("\(catalog.file): \(catalog.nonLiteralCalls) chamada(s) text(...) com chave não literal — a sincronia não consegue verificá-las")
        }
    }

    @Test("Não há tabela nem chave duplicada no código")
    func noDuplicates() {
        #expect(Set(catalogs.map(\.table)).count == catalogs.count, "Tabelas duplicadas")
        for catalog in catalogs {
            #expect(Set(catalog.keys).count == catalog.keys.count, "\(catalog.table): chaves duplicadas")
        }
    }

    @Test("Resolver lê o bundle real")
    func resolverReadsRealBundle() {
        let strings = AccordionStrings()
        #expect(strings.titleFallback != "title.fallback")
        #expect(strings.expandedValue != "a11y.value.expanded")
        #expect(strings.checkboxLabel("Item").contains("Item"))
    }

    @Test("Resolver substitui argumentos")
    func resolverFormatsArguments() {
        let strings = AccordionStrings(source: StubSource(format: "Selecionar %1$@"))
        #expect(strings.checkboxLabel("Item") == "Selecionar Item")
    }

    @Test("Texto com % literal e sem argumentos não é tratado como formato")
    func percentWithoutArgumentsIsLiteral() {
        let strings = AccordionStrings(source: StubSource(format: "Desconto de 100% hoje"))
        #expect(strings.titleFallback == "Desconto de 100% hoje")
    }

    private func report(_ catalog: DeclaredCatalog, in localization: String) {
        let declared = Set(catalog.keys)
        let inFile = Resources.keys(table: catalog.table, in: localization)
        for key in declared.subtracting(inFile) {
            Issue.record("Chave '\(key)' está no código mas falta em \(catalog.table).strings [\(localization)]")
        }
        for key in inFile.subtracting(declared) {
            Issue.record("Chave '\(key)' está em \(catalog.table).strings [\(localization)] mas não é usada no código")
        }
    }
}

private struct StubSource: TextSource {
    let format: String
    func string(forKey key: String, table: String) -> String { format }
}
