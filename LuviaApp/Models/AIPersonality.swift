import Foundation

enum AIPersonality: String, CaseIterable, Identifiable {
    case sweet = "甘えん坊"
    case cool = "クール"
    case cheerful = "元気"
    case intellectual = "知的"

    var id: String { rawValue }
}
