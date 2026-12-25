import Defaults
import Logging
import SwiftUI

struct SettingsView: View {
    @Binding var isPresented: Bool
    
    @Environment(\.logger) private var logger
    @Default(.settings) private var settings
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("General")) {
                    Toggle(isOn: $settings.verboseLogs, label: {
                        Text("Verbose logs")
                    })
                }
            }
            .navigationTitle(Text("Settings"))
            .subtitleIfAvailable(Text("Global options for all servers"))
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        // TODO: should log if settings are toggled
                        isPresented = false
                    } label: {
                        Image(systemName: "checkmark")
                    }
                }
            }
        }
    }
}
