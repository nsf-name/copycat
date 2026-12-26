import Foundation
import Logging
import SwiftUI

struct LogView: View {
    @Binding var isPresented: Bool

    @Environment(\.logger) private var logger
    @Environment(\.logReader) private var reader

    @State private var lines: [String] = []
    @State private var error: String? = nil

    private func load() async {
        do {
            lines = try await reader.tail()
        } catch {
            self.error = error.localizedDescription
        }
    }

    var body: some View {
        NavigationStack {
            let isEmpty = lines.allSatisfy(\.isEmpty)

            ZStack {
                if isEmpty {
                    ContentUnavailableView("No Output", systemImage: "text.alignleft")
                        .transition(.opacity.combined(with: .scale(scale: 0.95)))
                } else {
                    // TODO: would be nice to have horizontal scroll...
                    List(Array(lines.enumerated()), id: \.offset) { _, line in
                        Text(line).font(.caption.monospaced())
                    }
                    .transition(.opacity)
                }
            }
            .animation(.default, value: isEmpty)
            .overlay { if let error { Text(error) } }
            .navigationTitle(Text("Logs"))
            .subtitleIfAvailable(Text("Please share these if you have any issues"))
            .defaultScrollAnchor(.bottom)
            .task { await load() }
            .refreshable { await load() }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        Task {
                            do {
                                _ = try await reader.clear()
                                logger.info("Logs cleared")
                                error = nil
                            } catch {
                                self.error = error.localizedDescription
                            }
                            await load()
                        }
                    } label: {
                        Image(systemName: "trash")
                    }
                }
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
