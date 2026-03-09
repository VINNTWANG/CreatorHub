import SwiftUI

struct FeaturesView: View {
    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Everything You Need to Succeed",
                          subtitle: "Stop juggling multiple apps. Manage your entire creator business from one place.")

            LazyVGrid(columns: [GridItem(.flexible())], spacing: 16) {
                ForEach(Array(AppData.features.enumerated()), id: \.element.id) { index, feature in
                    FeatureCard(feature: feature)
                        .scrollAppear(delay: Double(index) * 0.08)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}

private struct FeatureCard: View {
    let feature: Feature

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(feature.icon)
                .font(.system(size: 36))

            Text(feature.title)
                .font(.title3.bold())

            Text(feature.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 6) {
                ForEach(feature.bullets, id: \.self) { bullet in
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark")
                            .font(.caption.bold())
                            .foregroundStyle(.green)
                        Text(bullet)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var icon: String? = nil

    var body: some View {
        VStack(spacing: 8) {
            if let icon {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.purple)
                    .padding(.bottom, 4)
            }
            Text(title)
                .font(.title2.bold())
                .multilineTextAlignment(.center)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.bottom, 8)
    }
}
