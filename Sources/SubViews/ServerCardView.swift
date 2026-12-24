import SwiftUI

struct ServerCardView: View {
    let server: CopypartyServer
    
    var body: some View {
        // TODO: put more things here.
        VStack {
            Text(server.host.absoluteString)
        }
    }
}

