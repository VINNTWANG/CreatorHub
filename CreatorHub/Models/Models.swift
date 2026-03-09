import Foundation

struct DashboardStat: Identifiable {
    let id = UUID()
    let label: String
    let value: String
    let change: String
    let isUp: Bool
}

struct Feature: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
    let bullets: [String]
}

struct StepItem: Identifiable {
    let id = UUID()
    let number: Int
    let title: String
    let description: String
}

struct Platform: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let status: PlatformStatus
}

enum PlatformStatus: String {
    case fullIntegration = "Full Integration"
    case analytics = "Analytics"
    case comingSoon = "Coming Soon"
}

struct PricingTier: Identifiable {
    let id = UUID()
    let name: String
    let monthlyPrice: Int
    let yearlyPrice: Int
    let description: String
    let isPopular: Bool
    let features: [PricingFeature]
    let buttonTitle: String
}

struct PricingFeature: Identifiable {
    let id = UUID()
    let text: String
    let included: Bool
}

struct Testimonial: Identifiable {
    let id = UUID()
    let rating: Int
    let quote: String
    let authorName: String
    let authorRole: String
    let authorEmoji: String
}

struct FAQItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
}
