import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Enable Keyboard") {
                    Label("Open Settings", systemImage: "gearshape")
                    Text("General > Keyboard > Keyboards > Add New Keyboard > Bagua Keyboard")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("Allow Full Access is not required.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Section("Input") {
                    Label("Tap upper trigram, then lower trigram", systemImage: "square.grid.3x3")
                    Text("Example: ☰ then ☷ inserts ䷋.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Bagua Keyboard")
        }
    }
}
