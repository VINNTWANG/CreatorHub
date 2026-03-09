import SwiftUI

struct PricingView: View {
    let onAction: () -> Void
    @State private var isYearly = false

    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Simple, Transparent Pricing",
                          subtitle: "Start free, upgrade when you're ready")

            // Toggle
            HStack(spacing: 12) {
                Text("Monthly")
                    .font(.subheadline.weight(isYearly ? .regular : .semibold))
                    .foregroundStyle(isYearly ? Color.secondary : Color.primary)

                Toggle("", isOn: $isYearly)
                    .labelsHidden()
                    .tint(.purple)
                    .onChange(of: isYearly) { Haptics.selection() }
                    .accessibilityLabel("Billing period toggle")
                    .accessibilityHint("Switch between monthly and yearly billing")

                HStack(spacing: 4) {
                    Text("Yearly")
                        .font(.subheadline.weight(isYearly ? .semibold : .regular))
                        .foregroundStyle(isYearly ? Color.primary : Color.secondary)
                    Text("Save 20%")
                        .font(.caption2.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(.green)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
            }

            // Cards
            ForEach(Array(AppData.pricingTiers.enumerated()), id: \.element.id) { index, tier in
                PricingCard(tier: tier, isYearly: isYearly, onAction: onAction)
                    .scrollAppear(delay: Double(index) * 0.1)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}

private struct PricingCard: View {
    let tier: PricingTier
    let isYearly: Bool
    let onAction: () -> Void

    private var displayPrice: Int {
        isYearly ? tier.yearlyPrice : tier.monthlyPrice
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if tier.isPopular {
                Text("Most Popular")
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        LinearGradient(colors: [.purple, .pink],
                                       startPoint: .leading, endPoint: .trailing)
                    )
                    .clipShape(Capsule())
            }

            Text(tier.name)
                .font(.title3.bold())

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("$\(displayPrice)")
                    .font(.system(size: 40, weight: .bold))
                    .contentTransition(.numericText())
                Text("/month")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .animation(.easeInOut(duration: 0.2), value: isYearly)

            Text(tier.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Divider()

            VStack(alignment: .leading, spacing: 10) {
                ForEach(tier.features) { feature in
                    HStack(spacing: 8) {
                        Image(systemName: feature.included ? "checkmark.circle.fill" : "xmark.circle")
                            .foregroundStyle(feature.included ? .green : Color.secondary.opacity(0.5))
                            .font(.subheadline)
                        Text(feature.text)
                            .font(.subheadline)
                            .foregroundStyle(feature.included ? Color.primary : Color.secondary.opacity(0.5))
                    }
                }
            }

            Button(action: onAction) {
                Text(tier.buttonTitle)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .foregroundStyle(tier.isPopular ? .white : .primary)
                    .background(
                        tier.isPopular
                            ? AnyShapeStyle(LinearGradient(colors: [.purple, .pink],
                                                           startPoint: .leading, endPoint: .trailing))
                            : AnyShapeStyle(Color(.secondarySystemGroupedBackground))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        tier.isPopular ? nil :
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(.separator), lineWidth: 1)
                    )
            }
        }
        .padding(24)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            tier.isPopular ?
            RoundedRectangle(cornerRadius: 16)
                .stroke(.purple, lineWidth: 2) : nil
        )
    }
}
