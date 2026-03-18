import SwiftUI

struct ContentView: View {
    @State private var showSimulator = false
    @AppStorage("useDarkBg") var useDarkBg = true

    var body: some View {
        Group {
            if showSimulator {
                MainTabView()
                    .transition(.opacity.combined(with: .scale(scale: 0.97)))
                    .environment(\.useDarkBackground, useDarkBg)
            } else {
                WelcomeView(useDarkBg: $useDarkBg) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        showSimulator = true
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct DarkBackgroundKey: EnvironmentKey {
    static let defaultValue = true
}

extension EnvironmentValues {
    var useDarkBackground: Bool {
        get { self[DarkBackgroundKey.self] }
        set { self[DarkBackgroundKey.self] = newValue }
    }
}

struct WelcomeView: View {
    @Binding var useDarkBg: Bool
    let onStart: () -> Void
    @State private var appeared = false

    var bgColor: Color {
        useDarkBg ? .black : Color(hex: "F0F2F5")
    }

    var textColor: Color {
        useDarkBg ? .white : Color(hex: "1A1A2E")
    }

    var body: some View {
        ZStack {
            bgColor.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                Image(systemName: "eye.trianglebadge.exclamationmark")
                    .font(.system(size: 72, weight: .light))
                    .foregroundStyle(Color.mmAccent)
                    .padding(.bottom, 24)
                    .opacity(appeared ? 1 : 0)
                    .scaleEffect(appeared ? 1 : 0.8)

                Text("MyopiaMirror")
                    .font(.system(size: 50, weight: .bold, design: .rounded))
                    .foregroundStyle(textColor)
                    .padding(.bottom, 10)
                    .opacity(appeared ? 1 : 0)
                    .offset(y: appeared ? 0 : 14)

                Text("See Through Nearsighted Eyes")
                    .font(.title2.weight(.medium))
                    .foregroundStyle(textColor.opacity(0.5))
                    .padding(.bottom, 48)
                    .opacity(appeared ? 1 : 0)
                    .offset(y: appeared ? 0 : 14)

                VStack(spacing: 6) {
                    Text("Experience what **1 in 3 students** see every day")
                        .foregroundStyle(textColor.opacity(0.65))
                    Text("without their glasses.")
                        .foregroundStyle(Color.mmAccent)
                        .fontWeight(.semibold)
                }
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.bottom, 40)
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 18)

                HStack(spacing: 12) {
                    Image(systemName: useDarkBg ? "moon.fill" : "sun.max.fill")
                        .font(.body)
                        .foregroundStyle(useDarkBg ? Color.mmAccent : Color.mmGold)

                    Text(useDarkBg ? "Dark Background" : "Light Background")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(textColor.opacity(0.7))

                    Toggle("", isOn: $useDarkBg)
                        .labelsHidden()
                        .tint(Color.mmAccent)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .background(
                    Capsule()
                        .fill(.ultraThinMaterial)
                        .overlay(
                            Capsule()
                                .stroke(Color.white.opacity(0.12), lineWidth: 1)
                        )
                )
                .padding(.bottom, 36)
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 20)

                Button(action: onStart) {
                    HStack(spacing: 10) {
                        Text("Begin Experience")
                            .font(.title3.weight(.semibold))
                        Image(systemName: "arrow.right")
                            .font(.title3.weight(.semibold))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 48)
                    .padding(.vertical, 18)
                    .background(Capsule().fill(Color.mmAccent))
                }
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 22)

                Spacer()
                Spacer()
            }
        }
        .animation(.easeInOut(duration: 0.3), value: useDarkBg)
        .onAppear {
            withAnimation(.easeOut(duration: 0.85).delay(0.1)) {
                appeared = true
            }
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            SimulatorView()
                .tabItem {
                    Label("Simulator", systemImage: "eye")
                }
                .tag(0)

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
                .tag(1)
        }
        .tint(Color.mmAccent)
    }
}
