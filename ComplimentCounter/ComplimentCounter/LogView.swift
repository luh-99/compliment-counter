import SwiftUI

struct LogView: View {
    @EnvironmentObject var store: ComplimentStore

    private let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()

    private let displayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .long
        return f
    }()

    private func displayDate(_ string: String) -> String {
        guard let d = dateFormatter.date(from: string) else { return string }
        return displayFormatter.string(from: d)
    }

    private func weekday(_ string: String) -> String {
        guard let d = dateFormatter.date(from: string) else { return "" }
        let f = DateFormatter()
        f.dateFormat = "EEEE"
        return f.string(from: d)
    }

    private var totalEver: Int {
        store.log.reduce(0) { $0 + $1.count }
    }

    var body: some View {
        ZStack {
            // Page content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Top spacing for glass header
                    Spacer().frame(height: 140)

                    if store.log.isEmpty {
                        emptyState
                    } else {
                        // Lifetime total card
                        GlassCard {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("All-Time Total")
                                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                                        .foregroundColor(.white.opacity(0.75))
                                        .tracking(1.5)
                                        .textCase(.uppercase)
                                    Text("\(totalEver) people")
                                        .font(.system(size: 30, weight: .heavy, design: .rounded))
                                        .foregroundStyle(
                                            LinearGradient(
                                                colors: [.white, Color(red: 0.7, green: 0.92, blue: 1.0)],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                }
                                Spacer()
                                Text("💙")
                                    .font(.system(size: 48))
                            }
                            .padding(20)
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 20)

                        // Daily entries
                        ForEach(store.log) { entry in
                            LogEntryRow(
                                weekday: weekday(entry.date),
                                date: displayDate(entry.date),
                                count: entry.count,
                                goal: store.goal
                            )
                            .padding(.horizontal, 16)
                            .padding(.bottom, 10)
                        }

                        Spacer().frame(height: 100)
                    }
                }
                .padding(.top, 0)
            }

            // Floating glass header
            VStack {
                GlassCard {
                    VStack(spacing: 4) {
                        Text("📖  Logbook")
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        Text("Your compliment history")
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                }
                .padding(.horizontal, 16)
                .padding(.top, 60)

                Spacer()
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 20) {
            Spacer().frame(height: 60)
            Text("💙")
                .font(.system(size: 72))
            Text("No entries yet")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text("Start tapping the button on the\nToday tab to log your compliments!")
                .font(.system(size: 15, design: .rounded))
                .foregroundColor(.white.opacity(0.75))
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

// MARK: - Log Entry Row

struct LogEntryRow: View {
    let weekday: String
    let date: String
    let count: Int
    let goal: Int

    private var hitGoal: Bool { count >= goal }

    var body: some View {
        GlassCard {
            HStack(spacing: 16) {
                // Date column
                VStack(alignment: .leading, spacing: 2) {
                    Text(weekday)
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.white.opacity(0.6))
                        .tracking(1.5)
                        .textCase(.uppercase)
                    Text(date)
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                }

                Spacer()

                // Count badge
                ZStack {
                    Capsule()
                        .fill(hitGoal
                            ? LinearGradient(colors: [Color(red: 0.3, green: 0.9, blue: 0.5), Color(red: 0.1, green: 0.7, blue: 0.4)], startPoint: .top, endPoint: .bottom)
                            : LinearGradient(colors: [Color(red: 0.4, green: 0.75, blue: 1.0), Color(red: 0.1, green: 0.5, blue: 0.9)], startPoint: .top, endPoint: .bottom)
                        )
                        .shadow(color: (hitGoal ? Color.green : Color.blue).opacity(0.4), radius: 6)

                    HStack(spacing: 4) {
                        if hitGoal {
                            Image(systemName: "star.fill")
                                .font(.system(size: 11))
                                .foregroundColor(.yellow)
                        }
                        Text("\(count)")
                            .font(.system(size: 20, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                        Text(count == 1 ? "person" : "people")
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.85))
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
        }
    }
}

// MARK: - Glass Card

struct GlassCard<Content: View>: View {
    let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        content()
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.6), .white.opacity(0.1)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1.5
                            )
                    )
                    .shadow(color: Color(red: 0.0, green: 0.2, blue: 0.6).opacity(0.3), radius: 12, y: 6)
            )
    }
}
