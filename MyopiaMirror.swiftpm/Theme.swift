import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 3:
            (r, g, b) = ((int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}

extension Color {
    static let mmAccent = Color(hex: "00D4AA")
    static let mmAccentBlue = Color(hex: "0099FF")
    static let mmDanger = Color(hex: "FF6B6B")
    static let mmPurple = Color(hex: "9B59B6")
    static let mmGold = Color(hex: "FFD700")
}

extension LinearGradient {
    static let mmAccent = LinearGradient(
        colors: [Color.mmAccent, Color.mmAccentBlue],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

struct GlassCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 20
    var borderColor: Color = .white

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(borderColor.opacity(0.12), lineWidth: 1)
                    )
            )
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = 20, borderColor: Color = .white) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius, borderColor: borderColor))
    }
}

struct AppBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(hex: "070B1E"),
                    Color(hex: "0F1535"),
                    Color(hex: "0A1628")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.mmAccent.opacity(0.06))
                .frame(width: 500, height: 500)
                .offset(x: -220, y: -320)
                .blur(radius: 100)

            Circle()
                .fill(Color.mmAccentBlue.opacity(0.05))
                .frame(width: 600, height: 600)
                .offset(x: 280, y: 350)
                .blur(radius: 120)
        }
    }
}
