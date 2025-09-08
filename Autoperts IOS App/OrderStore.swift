import Foundation

class OrderStore: ObservableObject {
    @Published var orders: [Order] = []

    func createOrder(sectionName: String, carModel: String, vinNumber: String) {
        let newOrder = Order(sectionName: sectionName, carModel: carModel, vinNumber: vinNumber)
        orders.append(newOrder)
    }

    func addPart(_ part: Part, to order: Order) {
        if let index = orders.firstIndex(where: { $0.id == order.id }) {
            orders[index].parts.append(part)
        }
    }

    func removePart(_ part: Part, from order: Order) {
        if let index = orders.firstIndex(where: { $0.id == order.id }) {
            orders[index].parts.removeAll { $0.id == part.id }
        }
    }

    func deleteOrder(_ order: Order) {
        orders.removeAll { $0.id == order.id }
    }
}
