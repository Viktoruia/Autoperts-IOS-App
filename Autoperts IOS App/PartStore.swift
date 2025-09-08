import Foundation

class PartStore: ObservableObject {
    @Published var parts: [Part] = []
    @Published var searchText: String = ""

    var filteredParts: [Part] {
        if searchText.isEmpty {
            return parts
        } else {
            return parts.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.partNumber.localizedCaseInsensitiveContains(searchText) ||
                $0.model.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    init() {
        loadParts()
    }

    private func loadParts() {
        guard let url = Bundle.main.url(forResource: "parts", withExtension: "json") else {
            print("parts.json не найден в Bundle")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([Part].self, from: data)
            self.parts = decoded
            print("Загружено запчастей: \(decoded.count)")
        } catch {
            print("Ошибка при загрузке JSON: \(error.localizedDescription)")
        }
    }
}
