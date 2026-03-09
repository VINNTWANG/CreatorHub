import SwiftUI

struct CTAView: View {
    let onSignup: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Text("Ready to Take Control?")
                .font(.title2.bold())
                .foregroundStyle(.white)

            Text("Join 10,000+ creators managing their business smarter")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.9))
                .multilineTextAlignment(.center)

            Button(action: onSignup) {
                Text("Start Free Trial →")
                    .font(.headline)
                    .foregroundStyle(.purple)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 16)
                    .background(.white)
                    .clipShape(Capsule())
            }
            .padding(.top, 4)

            Text("No credit card required • Cancel anytime")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 50)
        .padding(.horizontal, 20)
        .background(
            LinearGradient(colors: [.purple, .pink],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}
