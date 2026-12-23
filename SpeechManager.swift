import SwiftUI
import AVFoundation

class SpeechManager: ObservableObject {
    static let shared = SpeechManager()
    private let synthesizer = AVSpeechSynthesizer()
    
    func speak(_ text: String, pitch: Float = 1.0, rate: Float = 0.48) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "ar-SA") ?? AVSpeechSynthesisVoice(language: "ar")
        utterance.pitchMultiplier = pitch
        utterance.rate = rate
        
        synthesizer.speak(utterance)
    }
}
