import SwiftUI

struct HeroView: View {
    let onSignup: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            // Badge
            Text("🚀 Trusted by 10,000+ Creators")
                .font(.caption)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(.purple.opacity(0.15))
                .clipShape(Capsule())
                .foregroundStyle(.purple)
                .scrollAppear(delay: 0)

            // Title
            VStack(spacing: 4) {
                Text("Your Content Empire,")
                Text("One Dashboard")
            }
            .font(.system(size: 34, weight: .heavy))
            .multilineTextAlignment(.center)
            .foregroundStyle(
                LinearGradient(colors: [.purple, .pink],
                               startPoint: .leading, endPoint: .trailing)
            )
            .scrollAppear(delay: 0.05)

            // Subtitle
            Text("Track earnings, manage subscribers, schedule content, and protect your work across all platforms.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
                .scrollAppear(delay: 0.1)

            // Platform badges
            FlowLayout(spacing: 8) {
                ForEach(["OnlyFans", "Fansly", "Patreon", "Instagram", "Twitter/X", "+10 more"], id: \.self) { name in
                    Text(name)
                        .font(.caption)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color(.secondarySystemGroupedBackground))
                        .clipShape(Capsule())
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)
            .scrollAppear(delay: 0.15)

            // CTA
            VStack(spacing: 8) {
                Button(action: {
                    Haptics.medium()
                    onSignup()
                }) {
                    Text("Start Free Trial →")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(colors: [.purple, .pink],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .clipShape(Capsule())
                }
                .accessibilityLabel("Start Free Trial")
                .accessibilityHint("Opens the sign-up form to create a free account")

                Text("No credit card required")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            .scrollAppear(delay: 0.2)

            // Stats
            HStack(spacing: 40) {
                StatView(value: "$50M+", label: "Tracked Revenue")
                    .accessibilityLabel("$50M+ Tracked Revenue")
                    .accessibilityHint("Total revenue tracked on the platform")
                StatView(value: "10K+", label: "Active Creators")
                    .accessibilityLabel("10K+ Active Creators")
                    .accessibilityHint("Number of active creators using the platform")
                StatView(value: "1M+", label: "Content Protected")
                    .accessibilityLabel("1M+ Content Protected")
                    .accessibilityHint("Total pieces of content protected from piracy")
            }
            .padding(.top, 8)
            .scrollAppear(delay: 0.25)
        }
        .padding(.vertical, 40)
        .padding(.horizontal)
    }
}

private struct StatView: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2.bold())
            Text(label)
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layoutSubviews(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layoutSubviews(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                                  proposal: .unspecified)
        }
    }

    private func layoutSubviews(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
            maxX = max(maxX, x)
        }

        return (CGSize(width: maxX, height: y + rowHeight), positions)
    }
}
