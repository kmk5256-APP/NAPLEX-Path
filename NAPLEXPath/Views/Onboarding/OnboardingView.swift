import SwiftUI

struct OnboardingView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var page = 0
    
    var body: some View {
        VStack {
            TabView(selection: $page) {
                OnboardPage(
                    icon: "cross.case.fill",
                    title: "Built for the NAPLEX",
                    text: "Domain-weighted practice that mirrors the real exam blueprint — Foundational Knowledge, Medication Use Process, Person-Centered Care, and more."
                )
                .tag(0)
                
                OnboardPage(
                    icon: "chart.line.uptrend.xyaxis",
                    title: "Track What Matters",
                    text: "Readiness score, domain accuracy, streaks, and missed-question review. See exactly where you stand and what to attack next."
                )
                .tag(1)
                
                OnboardPage(
                    icon: "brain.head.profile",
                    title: "Study Smarter",
                    text: "Quick quizzes, timed blocks, domain focus, and smart review of what you missed. Clean, native, distraction-free."
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            
            Button {
                if page < 2 {
                    withAnimation { page += 1 }
                } else {
                    hasCompletedOnboarding = true
                }
            } label: {
                Text(page < 2 ? "Continue" : "Start Studying")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.brandPrimary)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct OnboardPage: View {
    let icon: String
    let title: String
    let text: String
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: icon)
                .font(.system(size: 64))
                .foregroundStyle(Color.brandPrimary)
            Text(title)
                .font(.title.weight(.bold))
                .multilineTextAlignment(.center)
            Text(text)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
            Spacer()
        }
    }
}
