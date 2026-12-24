import SwiftUI

struct AboutView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationStack {
            List {
                Text("""
                *Hello and thank you for using Copycat, an iOS client to [copyparty](https://github.com/9001/copyparty)!*
                
                This app lets you add copyparty servers to the Files app and interact with copyparty servers via a native Swift-based iOS app.
                """)
                Text("""
                This software, Copycat, is MIT-licensed and available at the GitHub page:
                [nsf-name/copycat](https://github.com/nsf-name/copycat). 
                
                If you encounter any problems or want any features, feel free to open an issue. 
                Party on! :D
                """)
                // TODO: put some image here, like the original Party UP! app
            }
            .navigationTitle(Text("About"))
            .subtitleIfAvailable(Text("Info on this software"))
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { isPresented = false } label: {
                        Image(systemName: "checkmark")
                    }
                }
            }
        }
    }
}

