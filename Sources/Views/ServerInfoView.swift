import SwiftUI

struct ServerInfoView: View {    
    @Binding var server: CopypartyServer
    
    @State private var showingEditServerPopover = false
    
    var body: some View {
        NavigationStack {
            List {
                Text(server.host.absoluteString)
                Text(server.pass ?? "(No password)")
            }
            .popover(isPresented: $showingEditServerPopover) {
                EditServerView(isPresented: $showingEditServerPopover, server: $server)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingEditServerPopover = true } label: {
                        Label("Edit Server", systemImage: "pencil")
                    }
                }
            }
            .navigationTitle("Server Info")
        }
    }
}

