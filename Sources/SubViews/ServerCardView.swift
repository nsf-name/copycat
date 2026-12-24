import Defaults
import SwiftUI

struct ServerCardView: View {
    let server: CopypartyServer
    @Default(.serverlist) private var serverlist
    
    var body: some View {
        // TODO: put more things here.
        VStack {
            Text(server.host.absoluteString)
        }.swipeActions(allowsFullSwipe: false) {
            Button(role: .destructive) {
                serverlist.remove(at: serverlist.firstIndex(of: server)!)
            } label: { Image(systemName: "trash") }.tint(.red)
            
            Button {
                print("totally edited")
            } label: { Image(systemName: "pencil") }.tint(.blue)
        }
    }
}

