import Foundation

struct Task: Identifiable, Codable {
    let id: UUID
    var name: String
    var sets: Int
    var isCompleted: Bool
}