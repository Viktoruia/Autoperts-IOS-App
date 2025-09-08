import SwiftUI

struct OrderDetailView: View {
    var order: Order
    @EnvironmentObject var orderStore: OrderStore

    var body: some View {
        VStack(alignment: .leading) {
            Text("Раздел: \(order.sectionName.isEmpty ? "—" : order.sectionName)")
            Text("Модель авто: \(order.carModel.isEmpty ? "—" : order.carModel)")
            Text("VIN: \(order.vinNumber.isEmpty ? "—" : order.vinNumber)")

            List {
                Section(header: Text("Запчасти в заказе")) {
                    ForEach(order.parts) { part in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(part.name)
                                Text("Номер: \(part.partNumber)")
                            }
                            Spacer()
                            Button(role: .destructive) {
                                orderStore.removePart(part, from: order)
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                    }
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Детали заказа")
    }
}
