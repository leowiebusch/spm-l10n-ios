# spm-l10n-ios

Pacote `DS` (design system) com os textos de cada componente em arquivos `.strings`.

## Como funciona

Cada componente tem **uma tabela** `.strings` e **um tipo** `<Componente>Strings` que a expõe como propriedades:

```swift
struct AccordionStrings: StringTable {
    static let table = "Accordion"
    var source: any TextSource = BundleTextSource()

    var titleFallback: String { text("title.fallback") }
    var expandedValue: String { text("a11y.value.expanded") }
    func checkboxLabel(_ item: String) -> String { text("a11y.selection.checkbox.label", item) }
}
```

Uso no componente: `private let strings = AccordionStrings()` e `Text(strings.titleFallback)`.

## Adicionar um texto

1. Declare a propriedade (ou função, se houver `%@`/`%d`) em `<Componente>Strings.swift`.
2. Adicione a chave em **cada idioma**: `Resources/<Componente>/<idioma>.lproj/<Componente>.strings`.

Textos de acessibilidade usam o prefixo `a11y.` na chave. Em frases com argumentos, use `%1$@`, `%2$@` (a ordem muda entre idiomas).

## Adicionar um componente

1. Crie `Components/<Nome>/<Nome>Strings.swift` conformando a `StringTable`.
2. Crie `Resources/<Nome>/<idioma>.lproj/<Nome>.strings`.

Não há registro nem mudança no `Package.swift`. O nome da tabela precisa ser único no pacote.

## Adicionar um idioma

Crie `<idioma>.lproj/` em cada pasta de `Resources/<Componente>/` e traduza. Nenhum código muda.

## Sincronia código ↔ `.strings`

`swift test` falha se:

- uma chave está no código e falta em algum idioma;
- uma chave está num `.strings` e não é usada no código;
- uma tabela `.strings` não tem tipo, ou o contrário;
- há chave ou tabela duplicada.

Para isso funcionar, siga a convenção: **um arquivo `*Strings.swift` por tabela, com `static let table = "..."` e a chave sempre como literal** em `text("chave")`. Chave montada por concatenação ou variável é rejeitada pelo teste.
