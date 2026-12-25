import Defaults
import Logging
import SwiftUI

struct ServerCardView: View {
    @Binding var server: CopypartyServer
    // delete function so parent NavStack pushes us to right View
    let onDelete: () -> Void

    @Environment(\.logger) private var logger
    @Default(.serverlist) private var serverlist

    @State private var showingEditServerPopover = false

    var body: some View {
        VStack {
            Text(server.host.absoluteString)
        }
        .swipeActions(allowsFullSwipe: false) {
            Button(role: .destructive) {
                logger.info("Deleted server: \(server.host.absoluteString)")
                onDelete()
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
