import SwiftUI

struct HomeView: View {
    @State private var status = "memeriksa…"

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Portal Griya Teknologi")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.tint)
                Text("Status backend: \(status)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .navigationTitle("Beranda")
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(Color(red: 0.055, green: 0.624, blue: 0.557))
        .task {
            do {
                let h = try await APIClient().health()
                status = "\(h.status) (v\(h.version))"
            } catch {
                status = "tidak terhubung"
            }
        }
    }
}

#Preview { HomeView() }
