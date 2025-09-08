import Foundation

struct Part: Identifiable, Codable {
    let id: UUID = UUID()
    let partNumber: String
    let name: String
    let model: String
}
