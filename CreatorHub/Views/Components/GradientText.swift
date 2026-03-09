import SwiftUI

struct GradientText: View {
    let text: String
    let font: Font

    var body: some View {
        Text(text)
            .font(font)
            .foregroundStyle(
                LinearGradient(colors: [.purple, .pink],
                               startPoint: .leading, endPoint: .trailing)
            )
    }
}
