/// Textos do Accordion — `Accordion.strings`.
/// Textos de acessibilidade usam o prefixo `a11y.` na chave.
enum AccordionCatalog: TextCatalog {
    static let table = "Accordion"
}

// MARK: - Visuais

extension LocalizedText where Catalog == AccordionCatalog {
    static var titleFallback: Self { .init("title.fallback") }
}

// MARK: - Acessibilidade

extension LocalizedText where Catalog == AccordionCatalog {
    static var expandedValue: Self  { .init("a11y.value.expanded") }
    static var collapsedValue: Self { .init("a11y.value.collapsed") }
    static var toggleHint: Self     { .init("a11y.hint.toggle") }

    static var checked: Self     { .init("a11y.selection.checked") }
    static var unchecked: Self   { .init("a11y.selection.unchecked") }
    static var selected: Self    { .init("a11y.selection.selected") }
    static var notSelected: Self { .init("a11y.selection.not_selected") }

    static func checkboxLabel(_ item: String) -> Self    { .init("a11y.selection.checkbox.label", item) }
    static func radioButtonLabel(_ item: String) -> Self { .init("a11y.selection.radio_button.label", item) }
}
