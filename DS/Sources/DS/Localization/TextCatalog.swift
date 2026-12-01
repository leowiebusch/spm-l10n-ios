/// Uma tabela `.strings` do design system.
///
/// Cada conjunto de textos (visuais ou de acessibilidade de um componente)
/// é um tipo que conforma este protocolo. O tipo serve de "namespace" tipado
/// para `LocalizedText`, sem enums aninhados.
protocol TextCatalog {
    /// Nome do arquivo `.strings`, sem extensão. Deve ser único em todo o pacote.
    static var table: String { get }
}
