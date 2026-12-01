import SwiftUI

public struct Card: View {
    private let strings = AccordionStrings()

    public init() {}

    public var body: some View {
        VStack {
            Text(strings.titleFallback)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color.red, in: RoundedRectangle(cornerRadius: 12))
    }
}
