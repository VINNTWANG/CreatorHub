import SwiftUI

struct HowItWorksView: View {
    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Get Started in 3 Minutes")

            VStack(spacing: 16) {
                ForEach(AppData.steps) { step in
                    HStack(spacing: 16) {
                        Text("\(step.number)")
                            .font(.title2.bold())
                            .foregroundStyle(.white)
                            .frame(width: 50, height: 50)
                            .background(
                                LinearGradient(colors: [.purple, .pink],
                                               startPoint: .topLeading, endPoint: .bottomTrailing)
                            )
                            .clipShape(Circle())

                        VStack(alignment: .leading, spacing: 4) {
                            Text(step.title)
                                .font(.headline)
                            Text(step.description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}
