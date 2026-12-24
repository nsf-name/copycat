import SwiftUI

struct ServerInfoView: View {    
    let server: CopypartyServer
    
    var body: some View {
        NavigationStack {
            List {
                Text(server.host.absoluteString)
                Text(server.pass ?? "(No password)")
            }
            .navigationTitle("Server Info")
        }
    }
}

