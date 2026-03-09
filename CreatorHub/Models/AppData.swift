import SwiftUI

struct AppData {
    // MARK: - Dashboard
    static let dashboardStats: [DashboardStat] = [
        DashboardStat(label: "Total Revenue", value: "$12,847", change: "+23%", isUp: true),
        DashboardStat(label: "Subscribers", value: "1,284", change: "+12%", isUp: true),
        DashboardStat(label: "Messages", value: "342", change: "-5%", isUp: false),
        DashboardStat(label: "Content Views", value: "45.2K", change: "+18%", isUp: true),
    ]

    static let chartData: [Double] = [65, 45, 78, 52, 88, 72, 95, 68, 82, 90, 75, 85]
    static let chartMonths = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
                              "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]

    // MARK: - Features
    static let features: [Feature] = [
        Feature(icon: "📊", title: "Revenue Dashboard",
                description: "Track earnings across all platforms in real-time. See trends, compare months, and forecast income.",
                bullets: ["Multi-platform revenue tracking", "Currency conversion", "Tax-ready reports"]),
        Feature(icon: "👥", title: "Subscriber CRM",
                description: "Know your fans better. Track top spenders, engagement, and automate your communication.",
                bullets: ["Fan profiles & history", "Top spender alerts", "Auto-messages & tags"]),
        Feature(icon: "📅", title: "Content Scheduler",
                description: "Plan and schedule content across all platforms. Never miss a posting window again.",
                bullets: ["Multi-platform posting", "Best time suggestions", "Content calendar"]),
        Feature(icon: "🛡️", title: "Content Protection",
                description: "AI-powered leak detection and automated DMCA takedowns to protect your content.",
                bullets: ["24/7 leak monitoring", "Auto DMCA takedowns", "Invisible watermarks"]),
        Feature(icon: "💰", title: "Tax & Finance",
                description: "Generate tax reports, track expenses, and stay compliant with ease.",
                bullets: ["1099/Tax reports", "Expense tracking", "Accountant export"]),
        Feature(icon: "🔒", title: "Privacy Tools",
                description: "Protect your identity with anonymous banking and privacy-first features.",
                bullets: ["Anonymous payment links", "Geo-blocking", "Identity protection"]),
    ]

    // MARK: - How It Works
    static let steps: [StepItem] = [
        StepItem(number: 1, title: "Connect Your Platforms",
                 description: "Link your OnlyFans, Fansly, Patreon and social accounts securely."),
        StepItem(number: 2, title: "See Your Data",
                 description: "Instantly view all earnings, subscribers, and content in one dashboard."),
        StepItem(number: 3, title: "Grow & Protect",
                 description: "Use insights to grow and let our AI protect your content 24/7."),
    ]

    // MARK: - Platforms
    static let platforms: [Platform] = [
        Platform(emoji: "🔵", name: "OnlyFans", status: .fullIntegration),
        Platform(emoji: "💜", name: "Fansly", status: .fullIntegration),
        Platform(emoji: "🟠", name: "Patreon", status: .fullIntegration),
        Platform(emoji: "📷", name: "Instagram", status: .analytics),
        Platform(emoji: "🐦", name: "Twitter/X", status: .analytics),
        Platform(emoji: "🎵", name: "TikTok", status: .analytics),
        Platform(emoji: "▶️", name: "YouTube", status: .analytics),
        Platform(emoji: "👻", name: "Snapchat", status: .comingSoon),
    ]

    // MARK: - Pricing
    static let pricingTiers: [PricingTier] = [
        PricingTier(name: "Free", monthlyPrice: 0, yearlyPrice: 0,
                    description: "For creators just starting out", isPopular: false,
                    features: [
                        PricingFeature(text: "1 platform connection", included: true),
                        PricingFeature(text: "Basic analytics", included: true),
                        PricingFeature(text: "30-day history", included: true),
                        PricingFeature(text: "Content protection", included: false),
                        PricingFeature(text: "Subscriber CRM", included: false),
                        PricingFeature(text: "Tax reports", included: false),
                    ], buttonTitle: "Get Started"),
        PricingTier(name: "Pro", monthlyPrice: 29, yearlyPrice: 23,
                    description: "For growing creators", isPopular: true,
                    features: [
                        PricingFeature(text: "Unlimited platforms", included: true),
                        PricingFeature(text: "Full analytics", included: true),
                        PricingFeature(text: "Unlimited history", included: true),
                        PricingFeature(text: "Content protection (100/mo)", included: true),
                        PricingFeature(text: "Subscriber CRM", included: true),
                        PricingFeature(text: "Tax reports", included: true),
                        PricingFeature(text: "Priority support", included: true),
                    ], buttonTitle: "Start Free Trial"),
        PricingTier(name: "Business", monthlyPrice: 99, yearlyPrice: 79,
                    description: "For agencies & top creators", isPopular: false,
                    features: [
                        PricingFeature(text: "Everything in Pro", included: true),
                        PricingFeature(text: "Unlimited protection", included: true),
                        PricingFeature(text: "Team members (5)", included: true),
                        PricingFeature(text: "API access", included: true),
                        PricingFeature(text: "White-label reports", included: true),
                        PricingFeature(text: "Dedicated manager", included: true),
                    ], buttonTitle: "Contact Sales"),
    ]

    // MARK: - Testimonials
    static let testimonials: [Testimonial] = [
        Testimonial(rating: 5,
                    quote: "Finally, I can see all my income in one place. The tax reports alone saved me $500 in accountant fees.",
                    authorName: "Sarah M.", authorRole: "$15K/month creator", authorEmoji: "👩"),
        Testimonial(rating: 5,
                    quote: "The leak detection found my content on 12 sites I didn't know about. Got them all taken down within 48 hours.",
                    authorName: "Mike T.", authorRole: "$8K/month creator", authorEmoji: "👨"),
        Testimonial(rating: 5,
                    quote: "I was spending 3 hours a day managing messages. The CRM auto-tags cut that down to 30 minutes.",
                    authorName: "Jessica L.", authorRole: "$25K/month creator", authorEmoji: "👩"),
    ]

    // MARK: - FAQs
    static let faqs: [FAQItem] = [
        FAQItem(question: "Is my data secure?",
                answer: "Absolutely. We use bank-level encryption (AES-256) and never store your platform passwords. We use OAuth for secure connections. Your data is yours - you can export or delete it anytime."),
        FAQItem(question: "Which platforms do you support?",
                answer: "We fully integrate with OnlyFans, Fansly, and Patreon for revenue tracking and subscriber management. We also connect to Instagram, Twitter/X, TikTok, and YouTube for analytics. More platforms coming soon!"),
        FAQItem(question: "How does content protection work?",
                answer: "Our AI scans the web 24/7 for your content. When we find unauthorized copies, we automatically file DMCA takedown requests. We also offer invisible watermarking to trace leaks back to the source."),
        FAQItem(question: "Can I cancel anytime?",
                answer: "Yes! No contracts, no commitments. Cancel with one click and you won't be charged again. Your data remains accessible for 30 days after cancellation."),
        FAQItem(question: "Do you take a percentage of my earnings?",
                answer: "Never. We charge a flat monthly fee only. Your earnings are 100% yours. We're a tool to help you grow, not a platform that takes a cut."),
        FAQItem(question: "Is this legal/safe to use?",
                answer: "Yes. CreatorHub is a legitimate business management tool. We're fully compliant with data protection laws (GDPR, CCPA). We don't host or distribute any content - we just help you manage your business."),
    ]
}
