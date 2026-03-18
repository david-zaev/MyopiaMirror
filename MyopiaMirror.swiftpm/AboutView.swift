import SwiftUI

struct AboutView: View {
    @Environment(\.useDarkBackground) private var useDarkBg

    var bgColor: Color {
        useDarkBg ? .black : Color(hex: "F0F2F5")
    }

    var textColor: Color {
        useDarkBg ? .white : Color(hex: "1A1A2E")
    }

    var body: some View {
        ZStack {
            bgColor
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.3), value: useDarkBg)

            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {

                    VStack {
                        Text("About MyopiaMirror")
                            .font(.largeTitle.bold())
                            .foregroundStyle(textColor)
                    }
                    .padding(.top, 30)

                    VStack(alignment: .leading, spacing: 14) {
                        Label("My Story", systemImage: "person.fill")
                            .font(.headline)
                            .foregroundStyle(Color.mmAccent)

                        Text("My best friend is nearsighted. Every day in class, they lean over to copy my notes because they can't read the board just a few metres away. I always used to wonder what they actually saw without their glasses.")
                            .font(.body)
                            .foregroundStyle(textColor.opacity(0.8))
                            .lineSpacing(5)

                        Text("I built MyopiaMirror to spread awareness. It lets you instantly see the world through their eyes — showing how glasses can completely change someone's reality in a split second.")
                            .font(.body)
                            .foregroundStyle(textColor.opacity(0.8))
                            .lineSpacing(5)

                        Text("This isn't just an app. It's the everyday reality of 1 in 3 students worldwide.")
                            .font(.callout.italic())
                            .foregroundStyle(textColor.opacity(0.55))
                            .lineSpacing(4)
                    }
                    .padding(20)
                    .glassCard()

                    VStack(alignment: .leading, spacing: 18) {
                        Label("Myopia Facts", systemImage: "chart.bar.fill")
                            .font(.headline)
                            .foregroundStyle(Color.mmAccentBlue)

                        factRow(icon: "globe.americas.fill", color: .mmAccentBlue,
                                text: "By 2050, nearly **5 billion people** will have myopia — roughly half the world's population.")

                        factRow(icon: "person.3.fill", color: .mmPurple,
                                text: "**1 in 3** students worldwide already has some degree of nearsightedness.")

                        factRow(icon: "iphone", color: .mmDanger,
                                text: "Extended screen time and less outdoor play are linked to **rising myopia rates** in children.")

                        factRow(icon: "eyeglasses", color: .mmAccent,
                                text: "Glasses, contacts, or surgery can correct myopia — but **many children go years undiagnosed**.")

                        factRow(icon: "sun.max.fill", color: .mmGold,
                                text: "Studies show **2+ hours outdoors daily** can significantly reduce the risk of developing myopia.")
                    }
                    .padding(20)
                    .glassCard()

                    VStack(alignment: .leading, spacing: 14) {
                        Label("How the Simulation Works", systemImage: "gearshape.fill")
                            .font(.headline)
                            .foregroundStyle(Color.mmGold)

                        Text("A nearsighted eye focuses light **in front of** the retina instead of on it. Distant objects appear blurry, while close objects stay sharp — that's why it's called \"near\" sight.")
                            .font(.body)
                            .foregroundStyle(textColor.opacity(0.8))
                            .lineSpacing(5)

                        Text("The diopter (D) measures severity. MyopiaMirror calculates a **far point** — the farthest distance you can see clearly — and applies increasing blur beyond it. At −1 D, your far point is 1 m; at −4 D, just 25 cm.")
                            .font(.body)
                            .foregroundStyle(textColor.opacity(0.8))
                            .lineSpacing(5)

                        HStack(spacing: 0) {
                            ForEach(0..<8, id: \.self) { i in
                                Rectangle()
                                    .fill(Color.mmAccent.opacity(1.0 - Double(i) * 0.12))
                                    .frame(height: 6)
                            }
                        }
                        .clipShape(Capsule())
                        .overlay(
                            HStack {
                                Text("Sharp")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .foregroundStyle(Color.mmAccent)
                                Spacer()
                                Text("Blurry")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .foregroundStyle(Color.mmDanger)
                            }
                            .padding(.top, 20)
                        )
                        .padding(.top, 4)
                        .padding(.bottom, 16)
                    }
                    .padding(20)
                    .glassCard()

                    VStack(spacing: 6) {
                        Text("Built with ❤️ in Skopje, North Macedonia")
                            .font(.footnote)
                            .foregroundStyle(textColor.opacity(0.35))
                        Text("Swift Student Challenge 2026")
                            .font(.caption2)
                            .foregroundStyle(textColor.opacity(0.25))
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 44)
                }
                .padding(.horizontal, 40)
            }
        }
    }

    func factRow(icon: String, color: Color, text: LocalizedStringKey) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(color)
                .frame(width: 26, alignment: .center)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(textColor.opacity(0.72))
                .lineSpacing(3)
        }
    }
}
