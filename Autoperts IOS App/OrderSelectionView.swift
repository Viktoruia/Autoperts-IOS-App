import SwiftUI

struct OrderSelectionView: View {
    let part: Part
    @EnvironmentObject var orderStore: OrderStore
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Количество заказов: \(orderStore.orders.count)")
                    .padding()
                    .foregroundColor(.gray)
                
                if orderStore.orders.isEmpty {
                    Text("Нет доступных заказов")
                        .foregroundColor(.gray)
                        .navigationTitle("Выбор заказа")
                } else {
                    List {
                        ForEach(orderStore.orders) { order in
                            Button {
                                orderStore.addPart(part, to: order)
                                dismiss()
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(order.sectionName.isEmpty ? "—" : order.sectionName).font(.headline)
                                    Text("Модель: \(order.carModel)")
                                    Text("VIN: \(order.vinNumber)")
                                }
                            }
                        }
                    }
                    .navigationTitle("Выбор заказа")
                }
            }
        }
    }
}
