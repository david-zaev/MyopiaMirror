import SwiftUI

struct DistanceLayer: Identifiable {
    let id = UUID()
    let distance: Double
    let label: String
    let text: String
}

struct SimulatorView: View {
    @Environment(\.useDarkBackground) private var useDarkBg
    @State private var diopter: Double = 3.5
    @State private var withGlasses: Bool = false

    let classroomLayers: [DistanceLayer] = [
        DistanceLayer(distance: 0.3,  label: "Your Notebook",   text: "Notes: Study ch. 5 tonight"),
        DistanceLayer(distance: 1.5,  label: "Classmate",       text: "Hey, did you do the homework?"),
        DistanceLayer(distance: 3.0,  label: "Whiteboard",      text: "Solve: 2x + 5 = 13\nTest on Friday!"),
        DistanceLayer(distance: 4.5,  label: "Wall Clock",      text: "10 : 45"),
    ]

    func blurFor(distance: Double) -> Double {
        guard diopter > 0, !withGlasses else { return 0 }
        let farPoint = 1.0 / diopter
        guard distance > farPoint else { return 0 }
        let ratio = 1.0 - (farPoint / distance)
        return ratio * diopter * 3.5
    }

    func fontFor(distance: Double) -> Font {
        switch distance {
        case ...0.5:  return .title2.weight(.medium)
        case 0.5...3: return .title3.weight(.medium)
        case 3...12:  return .body.weight(.medium)
        default:      return .callout.weight(.medium)
        }
    }

    var severityLabel: String {
        switch diopter {
        case 0:        return "Perfect vision (20/20)"
        case 0.25...1: return "Very mild — squinting at distant signs"
        case 1.25...3: return "Mild — can't read the board from the back"
        case 3.25...6: return "Moderate — blurry past arm's length"
        default:       return "Severe — only phone-distance is clear"
        }
    }

    var farPointText: String {
        guard diopter > 0 else { return "∞" }
        let fp = 1.0 / diopter
        if fp < 1 {
            return "\(Int(fp * 100)) cm"
        } else {
            return String(format: "%.1f m", fp)
        }
    }

    var body: some View {
        ZStack {
            (useDarkBg ? Color.black : Color(hex: "F0F2F5"))
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.3), value: useDarkBg)

            VStack(spacing: 0) {
                HStack(spacing: 12) {
                    Text("MyopiaMirror")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Spacer()

                    if diopter > 0 && !withGlasses {
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("Clear Range")
                                .font(.system(size: 10, weight: .semibold, design: .monospaced))
                                .foregroundStyle(Color.mmGold)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "viewfinder")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundStyle(Color.mmGold)
                                Text("Up to \(farPointText)")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(Capsule().fill(.ultraThinMaterial))
                        .overlay(Capsule().stroke(Color.white.opacity(0.1), lineWidth: 1))
                        .transition(.opacity.combined(with: .scale(scale: 0.9)))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 6)

                sliderBar
                    .padding(.horizontal, 16)
                    .padding(.top, 4)
                    .padding(.bottom, 6)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 14) {

                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 8) {
                                Text("3.0 m")
                                    .font(.system(.caption, design: .monospaced).bold())
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(Capsule().fill(Color.mmPurple))

                                Text("Whiteboard (First Row)")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(.white.opacity(0.65))

                                Spacer()

                                sharpnessIcon(blur: blurFor(distance: 3.0), accentColor: .mmPurple)
                            }

                            Image("whiteboard_bg")
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .blur(radius: blurFor(distance: 3.0))
                                .animation(.easeInOut(duration: 0.2), value: diopter)
                                .animation(.easeInOut(duration: 0.2), value: withGlasses)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .glassCard(cornerRadius: 16, borderColor: .mmPurple)
                        .padding(.horizontal, 16)

                        ForEach(Array(classroomLayers.enumerated()), id: \.element.id) { idx, layer in
                            distanceCard(layer: layer, index: idx)
                        }

                        glassesToggleView

                        VStack(spacing: 8) {
                            Image(systemName: "lightbulb.fill")
                                .font(.title3)
                                .foregroundStyle(Color.mmGold)

                            Text("Nearsighted people see far things blurry but close things perfectly sharp. Glasses fix it instantly — drag the slider to feel the difference.")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.5))
                                .multilineTextAlignment(.center)
                        }
                        .padding(16)
                        .glassCard()
                        .padding(.horizontal, 16)

                        Spacer(minLength: 30)
                    }
                    .padding(.top, 8)
                }
            }
        }
    }

    var sliderBar: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Myopia Strength")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                Spacer()
                Text("−\(String(format: "%.2f", diopter)) D")
                    .font(.system(.title3, design: .rounded).bold())
                    .foregroundStyle(diopter == 0 ? Color.mmAccent : Color.mmDanger)
                    .contentTransition(.numericText())
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: diopter)
            }

            GeometryReader { geo in
                let trackWidth = geo.size.width
                let thumbSize: CGFloat = 28
                let availableWidth = trackWidth - thumbSize
                let progress = diopter / 8.0
                let currentX = progress * availableWidth

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.1))
                        .frame(height: 8)

                    Capsule()
                        .fill(Color.mmAccent)
                        .frame(width: currentX + thumbSize / 2, height: 8)
                        .shadow(color: Color.mmAccent.opacity(progress * 0.5), radius: 8)

                    Circle()
                        .fill(.white)
                        .frame(width: thumbSize, height: thumbSize)
                        .shadow(color: .black.opacity(0.3), radius: 4, y: 2)
                        .overlay(
                            Circle()
                                .stroke(Color.mmAccent, lineWidth: 1)
                        )
                        .offset(x: currentX)
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    let newX = max(0, min(availableWidth, value.location.x - thumbSize / 2))
                                    let newProgress = newX / availableWidth
                                    let newDiopter = round((newProgress * 8.0) * 4) / 4.0
                                    if newDiopter != diopter {
                                        withAnimation(.interactiveSpring(response: 0.2, dampingFraction: 0.7)) {
                                            diopter = newDiopter
                                        }
                                    }
                                }
                        )
                }
                .sensoryFeedback(.selection, trigger: diopter)
            }
            .frame(height: 28)

            HStack {
                Text("Perfect · 0 D")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(Color.mmAccent.opacity(0.8))
                Spacer()
                Text(severityLabel)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.white.opacity(0.6))
                    .contentTransition(.opacity)
                    .animation(.easeInOut, value: severityLabel)
                Spacer()
                Text("Severe · −8 D")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(Color.mmDanger.opacity(0.8))
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.ultraThinMaterial)
        )
    }

    var glassesToggleView: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(withGlasses ? 0.15 : 0.05))
                    .frame(width: 44, height: 44)

                MinusLensShape(diopter: diopter)
                    .fill(withGlasses ? Color.mmAccent : Color.white.opacity(0.3))
                    .frame(width: 24, height: 28)
                    .shadow(color: .black.opacity(0.2), radius: 2)

                if !withGlasses {
                    // Strike through the lens if no glasses
                    Capsule()
                        .fill(Color.white.opacity(0.4))
                        .frame(width: 2, height: 32)
                        .rotationEffect(.degrees(45))
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.6), value: diopter)
            .animation(.spring(response: 0.4, dampingFraction: 0.6), value: withGlasses)

            VStack(alignment: .leading, spacing: 2) {
                Text("Glasses / Contacts")
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(withGlasses ? "Vision corrected" : "No correction")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.45))
            }

            Spacer()

            Toggle("", isOn: $withGlasses)
                .labelsHidden()
                .tint(Color.mmAccent)
        }
        .padding(16)
        .glassCard()
        .padding(.horizontal, 16)
    }
    func sharpnessIcon(blur: Double, accentColor: Color) -> some View {
        let state = SharpnessState(blur: blur)

        return Image(systemName: state.icon)
            .font(.title3)
            .foregroundStyle(state.color(defaultAccent: accentColor))
            .contentTransition(.symbolEffect(.replace))
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: state.icon)
            .animation(.easeInOut(duration: 0.2), value: blur)
    }

    enum SharpnessState {
        case perfect, mild, struggling, blind

        init(blur: Double) {
            if blur < 0.5 { self = .perfect }
            else if blur < 2.0 { self = .mild }
            else if blur < 6.0 { self = .struggling }
            else { self = .blind }
        }

        var icon: String {
            switch self {
            case .perfect:    return "checkmark.circle.fill"
            case .mild:       return "eye.slash"
            case .struggling: return "eye.slash.fill"
            case .blind:      return "eye.slash.circle.fill"
            }
        }

        func color(defaultAccent: Color) -> Color {
            switch self {
            case .perfect:    return .green
            case .mild:       return .green
            case .struggling: return .yellow
            case .blind:      return .red
            }
        }
    }

    func distanceCard(layer: DistanceLayer, index: Int) -> some View {
        let blur = blurFor(distance: layer.distance)
        let accentColors: [Color] = [.mmAccent, .mmAccentBlue, .mmPurple, .mmDanger]
        let accent = accentColors[min(index, accentColors.count - 1)]

        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text(distanceLabel(layer.distance))
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(accent))

                Text(layer.label)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white.opacity(0.65))

                Spacer()

                sharpnessIcon(blur: blur, accentColor: accent)
            }

            Text(layer.text)
                .font(fontFor(distance: layer.distance))
                .foregroundStyle(.white.opacity(0.92))
                .blur(radius: blur)
                .animation(.easeInOut(duration: 0.2), value: blur)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassCard(cornerRadius: 16, borderColor: accent)
        .padding(.horizontal, 16)
    }

    func distanceLabel(_ d: Double) -> String {
        d < 1 ? "\(Int(d * 100)) cm" : (d == Double(Int(d)) ? "\(Int(d)) m" : String(format: "%.1f m", d))
    }
}

struct MinusLensShape: Shape {
    var diopter: Double
    
    var animatableData: Double {
        get { diopter }
        set { diopter = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height
        
        let centerThickness: CGFloat = 3.0
        let edgeThickness: CGFloat = centerThickness + CGFloat(diopter) * 1.5
        
        let leftEdgeX = width / 2 - edgeThickness / 2
        let rightEdgeX = width / 2 + edgeThickness / 2
        
        let leftCenterX = width / 2 - centerThickness / 2
        let rightCenterX = width / 2 + centerThickness / 2

        path.move(to: CGPoint(x: leftEdgeX, y: 0))
        
        path.addQuadCurve(
            to: CGPoint(x: leftEdgeX, y: height),
            control: CGPoint(x: leftCenterX - (edgeThickness - centerThickness), y: height / 2)
        )
        
        path.addLine(to: CGPoint(x: rightEdgeX, y: height))
        
        path.addQuadCurve(
            to: CGPoint(x: rightEdgeX, y: 0),
            control: CGPoint(x: rightCenterX + (edgeThickness - centerThickness), y: height / 2)
        )
        
        path.closeSubpath()
        return path
    }
}

