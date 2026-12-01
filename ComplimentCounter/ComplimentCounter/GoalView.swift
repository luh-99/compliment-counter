import SwiftUI

struct GoalView: View {
    @EnvironmentObject var store: ComplimentStore
    @State private var inputGoal: String = ""
    @State private var showSaved: Bool = false
    @FocusState private var focused: Bool

    // Preset options
    let presets = [3, 5, 10, 15, 20, 25]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                Spacer().frame(height: 60)

                // Header
                GlassCard {
                    VStack(spacing: 6) {
                        Text("⭐️  Set Your Goal")
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        Text("How many people do you want\nto compliment today?")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.75))
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                }
                .padding(.horizontal, 16)

                // Current goal display
                GlassCard {
                    VStack(spacing: 8) {
                        Text("Current Goal")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                            .tracking(2)
                            .textCase(.uppercase)

                        HStack(alignment: .firstTextBaseline, spacing: 4) {
                            Text("\(store.goal)")
                                .font(.system(size: 72, weight: .heavy, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, Color(red: 0.7, green: 0.92, blue: 1.0)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .shadow(color: Color(red: 0.1, green: 0.5, blue: 1.0).opacity(0.5), radius: 8, y: 4)
                            Text(store.goal == 1 ? "person" : "people")
                                .font(.system(size: 20, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.bottom, 10)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                }
                .padding(.horizontal, 16)

                // Quick presets
                VStack(alignment: .leading, spacing: 12) {
                    Text("Quick Pick")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .tracking(1.5)
                        .textCase(.uppercase)
                        .padding(.leading, 20)

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                        ForEach(presets, id: \.self) { preset in
                            Button {
                                HapticManager.play(.tap)
                                SoundManager.shared.playTap()
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                    store.setGoal(preset)
                                }
                                flashSaved()
                            } label: {
                                GlassCard {
                                    VStack(spacing: 2) {
                                        Text("\(preset)")
                                            .font(.system(size: 32, weight: .heavy, design: .rounded))
                                            .foregroundColor(store.goal == preset ? Color(red: 0.3, green: 0.9, blue: 0.5) : .white)
                                        Text(preset == 1 ? "person" : "people")
                                            .font(.system(size: 11, weight: .medium, design: .rounded))
                                            .foregroundColor(.white.opacity(0.65))
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                                    .overlay(
                                        store.goal == preset
                                            ? RoundedRectangle(cornerRadius: 24)
                                                .stroke(Color(red: 0.3, green: 0.9, blue: 0.5), lineWidth: 2)
                                            : nil
                                    )
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                            .scaleEffect(store.goal == preset ? 1.04 : 1.0)
                            .animation(.spring(), value: store.goal)
                        }
                    }
                    .padding(.horizontal, 16)
                }

                // Custom input
                GlassCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Custom Goal")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                            .tracking(1.5)
                            .textCase(.uppercase)

                        HStack(spacing: 12) {
                            TextField("Enter number…", text: $inputGoal)
                                .keyboardType(.numberPad)
                                .focused($focused)
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.white.opacity(0.12))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .stroke(Color.white.opacity(focused ? 0.6 : 0.2), lineWidth: 1.5)
                                        )
                                )

                            Button {
                                applyCustomGoal()
                            } label: {
                                Text("Set")
                                    .font(.system(size: 17, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 14)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(
                                                LinearGradient(
                                                    colors: [Color(red: 0.4, green: 0.75, blue: 1.0), Color(red: 0.1, green: 0.5, blue: 0.9)],
                                                    startPoint: .top,
                                                    endPoint: .bottom
                                                )
                                            )
                                            .shadow(color: Color.blue.opacity(0.4), radius: 8, y: 4)
                                    )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(20)
                }
                .padding(.horizontal, 16)

                // Saved confirmation
                if showSaved {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Goal saved!")
                            .font(.system(size: 15, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.2))
                            .overlay(Capsule().stroke(Color.white.opacity(0.3), lineWidth: 1))
                    )
                    .transition(.scale.combined(with: .opacity))
                }

                // Motivational note
                GlassCard {
                    VStack(spacing: 8) {
                        Text("💡 Tip")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                        Text("Research shows that giving compliments makes both you and the recipient happier. Start small — even 3 a day can change your whole outlook!")
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.white.opacity(0.85))
                            .multilineTextAlignment(.center)
                    }
                    .padding(20)
                }
                .padding(.horizontal, 16)

                Spacer().frame(height: 100)
            }
        }
        .onTapGesture {
            focused = false
        }
    }

    private func applyCustomGoal() {
        guard let n = Int(inputGoal), n > 0 else {
            HapticManager.play(.warning)
            return
        }
        HapticManager.play(.tap)
        SoundManager.shared.playTap()
        withAnimation(.spring()) {
            store.setGoal(n)
        }
        inputGoal = ""
        focused = false
        flashSaved()
    }

    private func flashSaved() {
        withAnimation(.spring()) { showSaved = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            withAnimation { showSaved = false }
        }
    }
}
