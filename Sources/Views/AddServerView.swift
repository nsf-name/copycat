import Defaults
import SwiftUI

struct AddServerView: View {
    @Binding var isPresented: Bool
    @Default(.serverlist) private var serverlist
    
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
                // TODO: we need to key servers by a UUID we use internally
                // since the unique combo of password+hostname is not safe
                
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
            .navigationTitle(Text("Add Server"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button { isPresented = false } label: {
                        Label("Cancel", systemImage: "xmark")
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        // TODO: this should add/remove the NSFileProviderDomain
                        // https://developer.apple.com/documentation/FileProvider/synchronizing-files-using-file-provider-extensions
                        // note that removing a provider deletes ALL the files!
                        serverlist.append(CopypartyServer(
                            // SAFETY: verified before this
                            host: serverURL(from: hostname)!,
                            // nil represents an empty password
                            pass: password.isEmpty ? nil: password,
                        ))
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

