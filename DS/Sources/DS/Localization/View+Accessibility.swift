import SwiftUI

/// Modificadores de acessibilidade que só aceitam textos tipados de um catálogo.
extension View {
    func accessibilityLabel<Catalog: TextCatalog>(
        _ text: LocalizedText<Catalog>,
        using resolver: TextResolver<Catalog>
    ) -> some View {
        accessibilityLabel(resolver(text))
    }

    func accessibilityHint<Catalog: TextCatalog>(
        _ text: LocalizedText<Catalog>,
        using resolver: TextResolver<Catalog>
    ) -> some View {
        accessibilityHint(resolver(text))
    }

    func accessibilityValue<Catalog: TextCatalog>(
        _ text: LocalizedText<Catalog>,
        using resolver: TextResolver<Catalog>
    ) -> some View {
        accessibilityValue(resolver(text))
    }
}
