import SwiftUI

struct ServerCardView: View {
    let server: CopypartyServer
    
    var body: some View {
        // TODO: put more things here.
        VStack {
            Text(server.host.absoluteString)
        }.swipeActions(allowsFullSwipe: false) {
            Button(role: .destructive) {
                print("totally deleted")
            } label: {
                Text("delete")
            }.tint(.red)
        }
    }
}

