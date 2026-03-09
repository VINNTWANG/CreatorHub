import SwiftUI

struct ContentView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var toastManager: ToastManager
    @State private var showAuthSheet = false
    @State private var authMode: AuthMode = .signup

    var body: some View {
        ZStack {
            NavigationStack {
                ScrollView {
                    VStack(spacing: 0) {
                        HeroView(onSignup: { showAuth(.signup) })
                            .scrollAppear(delay: 0)
                        DashboardPreviewView()
                            .scrollAppear(delay: 0.1)
                        FeaturesView()
                            .scrollAppear(delay: 0.15)
                        HowItWorksView()
                            .scrollAppear(delay: 0.2)
                        PlatformsView()
                            .scrollAppear(delay: 0.25)
                        PricingView(onAction: { showAuth(.signup) })
                            .scrollAppear(delay: 0.3)
                        TestimonialsView()
                            .scrollAppear(delay: 0.35)
                        FAQSectionView()
                            .scrollAppear(delay: 0.4)
                        CTAView(onSignup: { showAuth(.signup) })
                            .scrollAppear(delay: 0.45)
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("💎 CreatorHub")
                            .font(.title3.bold())
                            .foregroundStyle(
                                LinearGradient(colors: [.purple, .pink],
                                               startPoint: .leading, endPoint: .trailing)
                            )
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        HStack(spacing: 12) {
                            Button("Log In") { showAuth(.login) }
                                .foregroundStyle(.secondary)
                            Button("Start Free") { showAuth(.signup) }
                                .buttonStyle(.borderedProminent)
                                .tint(.purple)
                        }
                    }
                }
            }
            ToastView(message: toastManager.message, type: toastManager.type, isShowing: $toastManager.isShowing)
        }
        .sheet(isPresented: $showAuthSheet) {
            AuthSheetView(mode: $authMode)
                .environmentObject(toastManager)
        }
    }

    private func showAuth(_ mode: AuthMode) {
        authMode = mode
        showAuthSheet = true
    }
}

enum AuthMode {
    case signup, login
}
