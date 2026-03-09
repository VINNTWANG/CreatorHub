import SwiftUI

struct PlatformsView: View {
    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Works With All Major Platforms",
                          subtitle: "Connect once, manage everywhere")

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()),
                                GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(AppData.platforms) { platform in
                    PlatformCard(platform: platform)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}

private struct PlatformCard: View {
    let platform: Platform

    var body: some View {
        VStack(spacing: 8) {
            Text(platform.emoji)
                .font(.system(size: 28))
            Text(platform.name)
                .font(.caption2.weight(.medium))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Text(platform.status.rawValue)
                .font(.system(size: 8, weight: .medium))
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background(statusColor.opacity(0.15))
                .foregroundStyle(statusColor)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var statusColor: Color {
        switch platform.status {
        case .fullIntegration: return .green
        case .analytics: return .secondary
        case .comingSoon: return .orange
        }
    }
}
