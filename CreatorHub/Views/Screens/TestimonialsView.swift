import SwiftUI

struct TestimonialsView: View {
    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Loved by Creators Worldwide")

            ForEach(Array(AppData.testimonials.enumerated()), id: \.element.id) { index, testimonial in
                TestimonialCard(testimonial: testimonial)
                    .scrollAppear(delay: Double(index) * 0.1)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}

private struct TestimonialCard: View {
    let testimonial: Testimonial

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 2) {
                ForEach(0..<testimonial.rating, id: \.self) { _ in
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                }
            }

            Text("\"\(testimonial.quote)\"")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .italic()

            HStack(spacing: 12) {
                Text(testimonial.authorEmoji)
                    .font(.title)

                VStack(alignment: .leading, spacing: 2) {
                    Text(testimonial.authorName)
                        .font(.subheadline.bold())
                    Text(testimonial.authorRole)
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
