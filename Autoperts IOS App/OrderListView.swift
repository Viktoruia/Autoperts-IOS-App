import SwiftUI

struct OrderListView: View {
    @EnvironmentObject var orderStore: OrderStore

    @State private var sectionName = ""
    @State private var carModel = ""
    @State private var vinNumber = ""

    var body: some View {
        NavigationView {
            VStack {
                Form {
                    Section(header: Text("Новый заказ")) {
                        TextField("Раздел (необязательно)", text: $sectionName)
                        TextField("Модель авто (необязательно)", text: $carModel)
                        TextField("VIN (необязательно)", text: $vinNumber)

                        Button("Создать заказ") {
                            orderStore.createOrder(
                                sectionName: sectionName.isEmpty ? "—" : sectionName,
                                carModel: carModel.isEmpty ? "—" : carModel,
                                vinNumber: vinNumber.isEmpty ? "—" : vinNumber
                            )
                            sectionName = ""
                            carModel = ""
                            vinNumber = ""
                        }
                    }

                    Section(header: Text("Список заказов")) {
                        List {
                            ForEach(orderStore.orders) { order in
                                NavigationLink(destination: OrderDetailView(order: order)) {
                                    VStack(alignment: .leading) {
                                        Text(order.sectionName).font(.headline)
                                        Text("Модель: \(order.carModel)")
                                        Text("VIN: \(order.vinNumber)")
                                    }
                                }
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { index in
                                    let order = orderStore.orders[index]
                                    orderStore.deleteOrder(order)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Заказы")
        }
    }
}
