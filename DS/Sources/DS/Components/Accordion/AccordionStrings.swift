/// Textos do Accordion — `Accordion.strings`.
/// Textos de acessibilidade usam o prefixo `a11y.` na chave.
struct AccordionStrings: StringTable {
    static let table = "Accordion"
    var source: any TextSource = BundleTextSource()

    // MARK: - Visuais

    var titleFallback: String { text("title.fallback") }

    // MARK: - Acessibilidade

    var expandedValue: String  { text("a11y.value.expanded") }
    var collapsedValue: String { text("a11y.value.collapsed") }
    var toggleHint: String     { text("a11y.hint.toggle") }

    var checked: String     { text("a11y.selection.checked") }
    var unchecked: String   { text("a11y.selection.unchecked") }
    var selected: String    { text("a11y.selection.selected") }
    var notSelected: String { text("a11y.selection.not_selected") }

    func checkboxLabel(_ item: String) -> String    { text("a11y.selection.checkbox.label", item) }
    func radioButtonLabel(_ item: String) -> String { text("a11y.selection.radio_button.label", item) }
}
