import Foundation
import Combine

struct DayLog: Identifiable, Codable {
    var id: String { date }
    let date: String          // "yyyy-MM-dd"
    var count: Int
}

class ComplimentStore: ObservableObject {
    @Published var todayCount: Int = 0
    @Published var goal: Int = 5
    @Published var log: [DayLog] = []

    private let todayKey    = "todayCount"
    private let todayDate   = "todayDate"
    private let goalKey     = "goal"
    private let logKey      = "log"

    private var currentDate: String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: Date())
    }

    init() {
        load()
    }

    // MARK: - Public

    func increment() {
        todayCount += 1
        save()
    }

    func setGoal(_ g: Int) {
        goal = max(1, g)
        save()
    }

    // MARK: - Persistence

    private func load() {
        let ud = UserDefaults.standard
        goal = ud.integer(forKey: goalKey) == 0 ? 5 : ud.integer(forKey: goalKey)

        // Check if stored date matches today; if not, archive and reset
        let stored = ud.string(forKey: todayDate) ?? ""
        let today  = currentDate

        if stored == today {
            todayCount = ud.integer(forKey: todayKey)
        } else {
            // Archive yesterday if it had any count
            let old = ud.integer(forKey: todayKey)
            if old > 0, !stored.isEmpty {
                archivePreviousDay(date: stored, count: old)
            }
            todayCount = 0
        }

        // Load log
        if let data = ud.data(forKey: logKey),
           let decoded = try? JSONDecoder().decode([DayLog].self, from: data) {
            log = decoded.sorted { $0.date > $1.date }
        }
    }

    private func save() {
        let ud = UserDefaults.standard
        ud.set(todayCount, forKey: todayKey)
        ud.set(currentDate, forKey: todayDate)
        ud.set(goal, forKey: goalKey)

        // Keep today's count in log too (live update)
        upsertToday()

        if let data = try? JSONEncoder().encode(log) {
            ud.set(data, forKey: logKey)
        }
    }

    private func upsertToday() {
        let today = currentDate
        if let idx = log.firstIndex(where: { $0.date == today }) {
            log[idx].count = todayCount
        } else if todayCount > 0 {
            log.insert(DayLog(date: today, count: todayCount), at: 0)
        }
        log.sort { $0.date > $1.date }
    }

    private func archivePreviousDay(date: String, count: Int) {
        if let idx = log.firstIndex(where: { $0.date == date }) {
            log[idx].count = count
        } else {
            log.append(DayLog(date: date, count: count))
        }
        log.sort { $0.date > $1.date }
    }
}
