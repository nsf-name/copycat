import SwiftUI

struct SettingsView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationStack {
            List {
                Text("""
                TODO: stuff will go here later
                """)
            }
            .navigationTitle(Text("Settings"))
            .subtitleIfAvailable(Text("Global options for all servers"))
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
