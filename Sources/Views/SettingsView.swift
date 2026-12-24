import Defaults
import SwiftUI

struct SettingsView: View {
    @Binding var isPresented: Bool
    @Default(.config) private var config
    
    @State private var password: String = ""
    @State private var hostname: String = ""
    
    // validate that the URL is of the form http{s}://{something}
    func serverURL(from string: String) -> URL? {
        let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let parts = URLComponents(string: trimmed),
              let scheme = parts.scheme?.lowercased(),
              ["http", "https"].contains(scheme),
              let host = parts.host, !host.isEmpty
                else { return nil }
        return parts.url
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Server Configuation")) {
                    LabeledContent("Server URL") {
                        TextField("Server URL", text: $hostname, prompt: Text("\(config.hostname?.absoluteString ?? "Required")"))
                            .labelsHidden()
                            .multilineTextAlignment(.trailing)
                            .autocorrectionDisabled()
                            .textContentType(.URL)
                    }
                    LabeledContent("Password") {
                        SecureField("Password", text: $password, prompt:
                                        Text("\(config.password != nil ? "(Password saved)" : "Optional (Unset)")"))
                        .labelsHidden()
                        .multilineTextAlignment(.trailing)
                        .autocorrectionDisabled()
                        .textContentType(.password)
                    }
                }
            }
            .navigationTitle(Text("Settings"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button { isPresented = false } label: {
                        Label("Cancel", systemImage: "xmark")
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        // we know that it's safe by this point
                        config.hostname = serverURL(from: hostname)
                        // nil represents an empty password
                        config.password = password.isEmpty ? nil: password
                        isPresented = false
                    } label: {
                        Label("Save", systemImage: "checkmark")
                    }
                    .disabled(serverURL(from: hostname) == nil)
                }
            }
        }
    }
}

