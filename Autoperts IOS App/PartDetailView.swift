import SwiftUI

struct PartDetailView: View {
    let part: Part

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(part.name)
                .font(.largeTitle)
                .bold()

            Text("Номер: \(part.partNumber)")
                .font(.title2)

            Text("Модель: \(part.model)")
                .font(.title3)

            Spacer()
        }
        .padding()
        .navigationTitle("Информация")
    }
}
