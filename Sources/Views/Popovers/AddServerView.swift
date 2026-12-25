import Defaults
import Logging
import SwiftUI

struct AddServerView: View {
    @Binding var isPresented: Bool

    @Environment(\.logger) private var logger
    @Default(.serverlist) private var serverlist

    @State private var password: String = ""
    @State private var hostname: String = ""

    // validate that the URL is of the form http{s}://{something}
    private func serverURL(from string: String) -> URL? {
        let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let parts = URLComponents(string: trimmed),
              let scheme = parts.scheme?.lowercased(),
              ["http", "https"].contains(scheme),
              let host = parts.host, !host.isEmpty
                else { return nil }
        return parts.url
    }

    private func save() {
        let urlpath = serverURL(from: hostname)!

        serverlist.append(CopypartyServer(
            // SAFETY: verified before this
            host: urlpath,
            // nil represents an empty password
            pass: password.isEmpty ? nil: password,
        ))
        // TODO: this is a hack
        NSFileProviderManager.removeAllDomains { _ in }
        let identifier = NSFileProviderDomainIdentifier(rawValue: UUID().uuidString)
        let domain = NSFileProviderDomain(identifier: identifier, displayName: urlpath.host() ?? "Copyparty")
        NSFileProviderManager.add(domain) { _ in }
        logger.info("Added server: \(serverURL(from: hostname)!.absoluteString)")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Server Configuation")) {
                    LabeledContent("Server URL") {
                        TextField("Server URL", text: $hostname, prompt: Text("Required"))
                            .labelsHidden()
                            .multilineTextAlignment(.trailing)
                            .autocorrectionDisabled()
                            .textContentType(.URL)
                    }
                    LabeledContent("Password") {
                        SecureField("Password", text: $password, prompt: Text("Optional (Unset)"))
                        .labelsHidden()
                        .multilineTextAlignment(.trailing)
                        .autocorrectionDisabled()
                        .textContentType(.password)
                    }
                }
            }
            .navigationTitle(Text("Add Server"))
            .subtitleIfAvailable(Text("You can modify this later"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button { isPresented = false } label: {
                        Label("Cancel", systemImage: "xmark")
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        save()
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
