import AVFoundation

class SoundManager {
    static let shared = SoundManager()
    private var players: [String: AVAudioPlayer] = [:]

    private init() {
        // Use system sounds via AudioServicesPlaySystemSound for Frutiger Aero vibes
        // These are the closest built-in iOS sounds to that era
    }

    /// Play a bright "ding" sound using AudioToolbox system sounds
    func playTap() {
        // System sound 1057 = "Tink" — bright, airy, iOS-era
        AudioServicesPlaySystemSound(1057)
    }

    func playGoalReached() {
        // System sound 1025 = triumphant chime
        AudioServicesPlaySystemSound(1025)
    }

    func playUndo() {
        AudioServicesPlaySystemSound(1052)
    }
}

import AudioToolbox
