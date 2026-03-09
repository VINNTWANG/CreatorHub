import SwiftUI

struct FAQSectionView: View {
    var body: some View {
        VStack(spacing: 24) {
            SectionHeader(title: "Frequently Asked Questions")
            FAQListView(items: AppData.faqs)
        }
        .padding(.horizontal)
        .padding(.vertical, 40)
    }
}
