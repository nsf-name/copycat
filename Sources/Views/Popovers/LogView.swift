import Foundation
import SwiftUI

struct LogView: View {
    @Binding var isPresented: Bool
    
    @Environment(\.logReader) private var reader

    @State private var lines: [String] = []
    @State private var error: String?

    private func load() async {
        do {
            lines = try await reader.tail()
            error = nil
        } catch {
            self.error = error.localizedDescription
        }
    }

    var body: some View {
        NavigationStack {
            List(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line).font(.caption.monospaced())
            }
            .navigationTitle(Text("Logs"))
            .subtitleIfAvailable(Text("Please share these if you have any issues"))
            .overlay { if let error { Text(error) } }
            .defaultScrollAnchor(.bottom)
            .task { await load() }
            .refreshable { await load() }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isPresented = false
                    } label: {
                        Image(systemName: "checkmark")
                    }
                }
            }
        }
    }
}
