import Defaults
import Logging
import SwiftUI

struct ServerInfoView: View {
    @Binding var server: CopypartyServer
    // delete function so parent NavStack pushes us to right View
    let onDelete: () -> Void

    @Environment(\.logger) private var logger
    @Default(.serverlist) private var serverlist

    @State private var showingEditServerPopover = false

    var body: some View {
        NavigationStack {
            List {
                Text("Host: \(server.host.host()!)")
                Text("Pass: \(server.pass ?? "(No password)")")
            }
            .popover(isPresented: $showingEditServerPopover) {
                EditServerView(isPresented: $showingEditServerPopover, server: $server)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        logger.info("Deleted server: \(server.host.absoluteString)")
                        onDelete()
                    } label: {
                        Label("Delete Server", systemImage: "trash")
                    }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button { showingEditServerPopover = true } label: {
                        Label("Edit Server", systemImage: "pencil")
                    }
                }
            }
            .navigationTitle("Server Info")
            .subtitleIfAvailable(Text("\(server.host.absoluteString)"))
        }
    }
}
