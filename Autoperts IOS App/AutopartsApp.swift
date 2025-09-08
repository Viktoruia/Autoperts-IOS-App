import SwiftUI

@main
struct AutopartsApp: App {
    @StateObject private var orderStore = OrderStore()

    var body: some Scene {
        WindowGroup {
            TabView {
                MainView()
                    .environmentObject(orderStore)
                    .tabItem {
                        Label("Запчасти", systemImage: "magnifyingglass")
                    }

                OrderListView()
                    .environmentObject(orderStore)
                    .tabItem {
                        Label("Заказы", systemImage: "doc.text")
                    }
            }
            .accentColor(AppTheme.Colors.orange)
        }
    }
}
