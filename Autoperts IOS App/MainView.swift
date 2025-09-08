import SwiftUI

struct MainView: View {
    @StateObject private var store = PartStore()
    @EnvironmentObject var orderStore: OrderStore
    
    @State private var selectedPart: Part?
    @State private var selectedPartForNewOrder: Part?
    @State private var creatingNewOrder = false
    @State private var newOrderSection = ""
    @State private var newOrderModel = ""
    @State private var newOrderVIN = ""
    
    var groupedParts: [String: (name: String, models: [String])] {
        Dictionary(grouping: store.filteredParts, by: { $0.partNumber })
            .mapValues { parts in
                (
                    name: parts.first?.name ?? "",
                    models: Array(Set(parts.map { $0.model }))
                )
            }
    }
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Поиск по номеру, названию или модели", text: $store.searchText)
                    .brandFieldStyle()
                    .padding()
                
                List(groupedParts.sorted(by: { $0.key < $1.key }), id: \.key) { partNumber, data in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(data.name).font(AppTheme.Fonts.title)
                        Text("Номер: \(partNumber)").foregroundColor(AppTheme.Colors.textSecondary)
                        Text("Количество: \(store.filteredParts.filter { $0.partNumber == partNumber }.count)")
                            .foregroundColor(AppTheme.Colors.textSecondary)
                        Text("Модели: \(data.models.joined(separator: ", "))")
                            .foregroundColor(AppTheme.Colors.textSecondary)
                        
                        HStack {
                            Spacer()
                            Menu {
                                Button("Добавить в заказ") {
                                    selectedPart = store.filteredParts.first(where: { $0.partNumber == partNumber })
                                }
                                Button("Создать новый заказ") {
                                    selectedPartForNewOrder = store.filteredParts.first(where: { $0.partNumber == partNumber })
                                    creatingNewOrder = true
                                }
                            } label: {
                                Label("Добавить", systemImage: "plus")
                            }
                            
                            .brandButtonStyle()
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Запчасти")
            .sheet(item: $selectedPart) { part in
                NavigationView {
                    List {
                        ForEach(orderStore.orders) { order in
                            Button {
                                orderStore.addPart(part, to: order)
                                selectedPart = nil
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(order.sectionName).font(AppTheme.Fonts.title)
                                    Text("Модель: \(order.carModel)").foregroundColor(AppTheme.Colors.textSecondary)
                                    Text("VIN: \(order.vinNumber)").foregroundColor(AppTheme.Colors.textSecondary)
                                }
                            }
                        }
                    }
                    .navigationTitle("Выбор заказа")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Закрыть") {
                                selectedPart = nil
                            }
                        }
                    }
                }
            }
            
            .sheet(isPresented: $creatingNewOrder) {
                NavigationView {
                    Form {
                        Section(header: Text("Новый заказ")) {
                            TextField("Раздел", text: $newOrderSection)
                                .brandFieldStyle()
                            TextField("Модель авто", text: $newOrderModel)
                                .brandFieldStyle()
                            TextField("VIN", text: $newOrderVIN)
                                .brandFieldStyle()
                            
                            Button(action: {
                                let order = Order(
                                    sectionName: newOrderSection.isEmpty ? "—" : newOrderSection,
                                    carModel: newOrderModel.isEmpty ? "—" : newOrderModel,
                                    vinNumber: newOrderVIN.isEmpty ? "—" : newOrderVIN
                                )
                                orderStore.orders.append(order)
                                
                                if let part = selectedPartForNewOrder {
                                    orderStore.addPart(part, to: order)
                                }
                                
                                creatingNewOrder = false
                                selectedPartForNewOrder = nil
                                newOrderSection = ""
                                newOrderModel = ""
                                newOrderVIN = ""
                            }) {
                                Text("Создать заказ и добавить")
                                    .frame(maxWidth: .infinity)
                            }
                            .brandButtonStyle()
                        }
                    }
                    .navigationTitle("Новый заказ")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Отмена") {
                                creatingNewOrder = false
                                selectedPartForNewOrder = nil
                            }
                        }
                    }
                }
            }
        }
    }
}
