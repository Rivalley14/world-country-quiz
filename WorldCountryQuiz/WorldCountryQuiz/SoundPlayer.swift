import AVFoundation

/// 正解音・不正解音をその場で合成して再生する(外部音源ファイル不要)
final class SoundPlayer {
    static let shared = SoundPlayer()

    private let engine = AVAudioEngine()
    private let playerNode = AVAudioPlayerNode()
    private let sampleRate: Double = 44100
    private let format: AVAudioFormat

    private lazy var correctBuffer = Self.makeTone(
        frequencies: [1046.5, 1318.5, 1568.0], // C6 - E6 - G6 の上昇アルペジオ
        noteDuration: 0.11,
        sampleRate: sampleRate,
        shape: .sine
    )
    private lazy var incorrectBuffer = Self.makeTone(
        frequencies: [220.0, 174.6], // 低く落ちるブザー音
        noteDuration: 0.16,
        sampleRate: sampleRate,
        shape: .square
    )

    private init() {
        format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1)!
        engine.attach(playerNode)
        engine.connect(playerNode, to: engine.mainMixerNode, format: format)
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers, .duckOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    func playCorrect() {
        play(correctBuffer)
    }

    func playIncorrect() {
        play(incorrectBuffer)
    }

    private func play(_ buffer: AVAudioPCMBuffer) {
        if !engine.isRunning {
            try? engine.start()
        }
        playerNode.stop()
        playerNode.scheduleBuffer(buffer, at: nil)
        playerNode.play()
    }

    private enum WaveShape {
        case sine
        case square
    }

    private static func makeTone(frequencies: [Double], noteDuration: Double, sampleRate: Double, shape: WaveShape) -> AVAudioPCMBuffer {
        let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1)!
        let framesPerNote = Int(noteDuration * sampleRate)
        let totalFrames = framesPerNote * frequencies.count
        let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(totalFrames))!
        buffer.frameLength = AVAudioFrameCount(totalFrames)
        let channel = buffer.floatChannelData![0]

        let attack = 0.01
        let release = 0.04

        for (noteIndex, frequency) in frequencies.enumerated() {
            let base = noteIndex * framesPerNote
            for i in 0..<framesPerNote {
                let t = Double(i) / sampleRate
                let raw: Double
                switch shape {
                case .sine:
                    raw = sin(2.0 * .pi * frequency * t)
                case .square:
                    raw = sin(2.0 * .pi * frequency * t) >= 0 ? 1.0 : -1.0
                }
                let timeToEnd = noteDuration - t
                var envelope = 1.0
                if t < attack {
                    envelope = t / attack
                } else if timeToEnd < release {
                    envelope = max(0, timeToEnd / release)
                }
                channel[base + i] = Float(raw * envelope * 0.3)
            }
        }
        return buffer
    }
}
