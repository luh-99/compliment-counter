import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: ComplimentStore

    @State private var buttonScale: CGFloat = 1.0
    @State private var ripples: [RippleEffect] = []
    @State private var floatingHearts: [FloatingHeart] = []
    @State private var showGoalBurst: Bool = false
    @State private var numberBounce: Bool = false

    private var progress: Double {
        guard store.goal > 0 else { return 0 }
        return min(Double(store.todayCount) / Double(store.goal), 1.0)
    }

    private var progressColor: Color {
        switch progress {
        case ..<0.4:  return Color(red: 0.3, green: 0.75, blue: 1.0)
        case ..<0.7:  return Color(red: 0.4, green: 0.9, blue: 0.6)
        case ..<1.0:  return Color(red: 1.0, green: 0.85, blue: 0.3)
        default:      return Color(red: 0.4, green: 1.0, blue: 0.5)
        }
    }

    var body: some View {
        ZStack {
            // Floating hearts layer
            ForEach(floatingHearts) { heart in
                Text("💙")
                    .font(.system(size: heart.size))
                    .position(heart.position)
                    .opacity(heart.opacity)
                    .rotationEffect(.degrees(heart.rotation))
                    .animation(.easeOut(duration: 1.4), value: heart.opacity)
            }

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 4) {
                    Text("Spread the Love")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.85))
                        .tracking(2)
                        .textCase(.uppercase)

                    Text("Today")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
                }
                .padding(.top, 60)

                Spacer()

                // Giant counter
                ZStack {
                    // Glass pill
                    RoundedRectangle(cornerRadius: 36, style: .continuous)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 36)
                                .stroke(Color.white.opacity(0.5), lineWidth: 1.5)
                        )
                        .shadow(color: Color(red: 0.1, green: 0.4, blue: 0.9).opacity(0.4), radius: 20, y: 10)
                        .frame(width: 220, height: 160)

                    VStack(spacing: 0) {
                        Text("\(store.todayCount)")
                            .font(.system(size: 96, weight: .heavy, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, Color(red: 0.7, green: 0.92, blue: 1.0)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .shadow(color: Color(red: 0.1, green: 0.5, blue: 1.0).opacity(0.5), radius: 8, y: 4)
                            .scaleEffect(numberBounce ? 1.18 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.5), value: numberBounce)

                        Text(store.todayCount == 1 ? "person" : "people")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.75))
                    }
                }
                .padding(.bottom, 32)

                // Progress ring
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.2), lineWidth: 10)
                        .frame(width: 120, height: 120)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            LinearGradient(
                                colors: [progressColor, progressColor.opacity(0.6)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                        .frame(width: 120, height: 120)
                        .rotationEffect(.degrees(-90))
                        .animation(.spring(response: 0.6, dampingFraction: 0.7), value: progress)

                    VStack(spacing: 2) {
                        Text("\(store.todayCount)/\(store.goal)")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        Text("goal")
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(.bottom, 40)

                // BIG TAP BUTTON
                ZStack {
                    // Ripples
                    ForEach(ripples) { r in
                        Circle()
                            .stroke(Color.white.opacity(r.opacity), lineWidth: 2)
                            .frame(width: r.size, height: r.size)
                            .animation(.easeOut(duration: 0.8), value: r.size)
                    }

                    Button(action: handleTap) {
                        ZStack {
                            // Outer glow circle
                            Circle()
                                .fill(
                                    RadialGradient(
                                        colors: [
                                            Color(red: 0.4, green: 0.75, blue: 1.0),
                                            Color(red: 0.1, green: 0.45, blue: 0.9)
                                        ],
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 85
                                    )
                                )
                                .frame(width: 170, height: 170)
                                .shadow(color: Color(red: 0.2, green: 0.6, blue: 1.0).opacity(0.7), radius: 24, y: 8)
                                .overlay(
                                    // Glossy highlight
                                    Ellipse()
                                        .fill(
                                            LinearGradient(
                                                colors: [.white.opacity(0.55), .clear],
                                                startPoint: .top,
                                                endPoint: .center
                                            )
                                        )
                                        .frame(width: 120, height: 60)
                                        .offset(y: -38)
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.4), lineWidth: 2)
                                )

                            VStack(spacing: 6) {
                                Text("💙")
                                    .font(.system(size: 46))
                                Text("Tap!")
                                    .font(.system(size: 17, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(color: .black.opacity(0.2), radius: 2)
                            }
                        }
                    }
                    .scaleEffect(buttonScale)
                    .animation(.spring(response: 0.25, dampingFraction: 0.5), value: buttonScale)
                    .buttonStyle(PlainButtonStyle())
                }
                .frame(height: 200)

                // Goal reached label
                if store.todayCount >= store.goal && store.goal > 0 {
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("Goal reached! 🎉")
                            .font(.system(size: 15, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.2))
                            .overlay(Capsule().stroke(Color.white.opacity(0.4), lineWidth: 1))
                    )
                    .transition(.scale.combined(with: .opacity))
                }

                Spacer()
            }
            .padding(.horizontal)
        }
    }

    // MARK: - Actions

    private func handleTap() {
        let wasAtGoal = store.todayCount >= store.goal
        store.increment()

        // Haptic
        HapticManager.play(.tap)

        // Sound
        SoundManager.shared.playTap()

        // Button bounce
        buttonScale = 0.88
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            buttonScale = 1.0
        }

        // Number bounce
        numberBounce = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            numberBounce = false
        }

        // Ripple
        addRipple()

        // Floating heart
        addFloatingHeart()

        // Goal reached celebration
        if !wasAtGoal && store.todayCount >= store.goal {
            HapticManager.play(.success)
            SoundManager.shared.playGoalReached()
            withAnimation(.spring()) {
                showGoalBurst = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                showGoalBurst = false
            }
        }
    }

    private func addRipple() {
        let id = UUID()
        let r = RippleEffect(id: id, size: 170, opacity: 0.6)
        ripples.append(r)

        withAnimation(.easeOut(duration: 0.8)) {
            if let idx = ripples.firstIndex(where: { $0.id == id }) {
                ripples[idx].size = 320
                ripples[idx].opacity = 0
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) {
            ripples.removeAll { $0.id == id }
        }
    }

    private func addFloatingHeart() {
        let screenW = UIScreen.main.bounds.width
        let startX = CGFloat.random(in: screenW * 0.2 ... screenW * 0.8)
        let startY = UIScreen.main.bounds.height * 0.65

        let heart = FloatingHeart(
            id: UUID(),
            position: CGPoint(x: startX, y: startY),
            targetY: startY - CGFloat.random(in: 180...320),
            size: CGFloat.random(in: 18...34),
            rotation: Double.random(in: -30...30),
            opacity: 1.0
        )
        floatingHearts.append(heart)

        withAnimation(.easeOut(duration: 1.4)) {
            if let idx = floatingHearts.firstIndex(where: { $0.id == heart.id }) {
                floatingHearts[idx].position.y = heart.targetY
                floatingHearts[idx].opacity = 0
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            floatingHearts.removeAll { $0.id == heart.id }
        }
    }
}

// MARK: - Effect Models

struct RippleEffect: Identifiable {
    let id: UUID
    var size: CGFloat
    var opacity: Double
}

struct FloatingHeart: Identifiable {
    let id: UUID
    var position: CGPoint
    var targetY: CGFloat
    var size: CGFloat
    var rotation: Double
    var opacity: Double
}
