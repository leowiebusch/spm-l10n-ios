import SwiftUI

public struct Card: View {
    private let texts = TextResolver<AccordionCatalog>()

    public init() {}

    public var body: some View {
        VStack {
            Text(texts(.titleFallback))
                .accessibilityValue(.expandedValue, using: texts)
                .accessibilityHint(.toggleHint, using: texts)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color.red, in: RoundedRectangle(cornerRadius: 12))
    }
}
