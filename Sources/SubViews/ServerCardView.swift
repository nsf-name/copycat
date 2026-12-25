import Defaults
import Logging
import SwiftUI

struct ServerCardView: View {
    @Binding var server: CopypartyServer

    @Environment(\.logger) private var logger
    @Default(.serverlist) private var serverlist

    @State private var showingEditServerPopover = false

    var body: some View {
        VStack {
            Text(server.host.absoluteString)
        }
        .swipeActions(allowsFullSwipe: false) {
            Button(role: .destructive) {
                // TODO: crashes on last item
                serverlist.remove(at: serverlist.firstIndex(of: server)!)
                logger.info("Deleted server: \(server.host.absoluteString)")
            } label: { Image(systemName: "trash") }.tint(.red)

            Button {
                showingEditServerPopover = true
            } label: { Image(systemName: "pencil") }.tint(.blue)
        }
        .popover(isPresented: $showingEditServerPopover) {
            EditServerView(isPresented: $showingEditServerPopover, server: $server)
        }
    }
}
