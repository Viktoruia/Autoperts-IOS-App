import Foundation

struct Order: Identifiable, Codable {
    let id: UUID
    var sectionName: String
    var carModel: String
    var vinNumber: String
    var parts: [Part]

    init(id: UUID = UUID(), sectionName: String, carModel: String, vinNumber: String, parts: [Part] = []) {
        self.id = id
        self.sectionName = sectionName
        self.carModel = carModel
        self.vinNumber = vinNumber
        self.parts = parts
    }
}
