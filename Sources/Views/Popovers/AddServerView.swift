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
            host: urlpath,
            // nil represents an empty password
            pass: password.isEmpty ? nil: password,
        ))
        // TODO: this is a hack; we need to also remove it on delete
        NSFileProviderManager.removeAllDomains { _ in }
        let ident = NSFileProviderDomainIdentifier(rawValue: UUID().uuidString)
        let provider = NSFileProviderDomain(identifier: ident, displayName: urlpath.host()!)
        NSFileProviderManager.add(provider) { _ in }
        logger.info("Added server: \(urlpath.absoluteString)")
    }

    // invariants that are true everywhere else in the code
    private func invalid() -> Bool {
        // must unwrap to a safe domain
        if let domain = serverURL(from: hostname) {
            // cannot have same domain
            let domainUnique = !serverlist.contains(where: { $0.host == domain })
            // must have a host value
            let domainHasHost = domain.host != nil
            // must have a valid scheme
            let domainHasScheme = domain.scheme != nil

            if domainUnique && domainHasHost && domainHasScheme {
                return false
            }
        }
        return true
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
                // TODO: put some type of wizard here that assists with adding server
                // should tell the user why their input is failing, if it is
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
                    .disabled(invalid())
                }
            }
        }
    }
}
