import Defaults
import Logging
import SwiftUI

struct EditServerView: View {
    @Binding var isPresented: Bool
    @Binding var server: CopypartyServer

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
        // TODO: this should add/remove the NSFileProviderDomain
        // https://developer.apple.com/documentation/FileProvider/synchronizing-files-using-file-provider-extensions
        // note that removing a provider deletes ALL the files!

        // we remove and re-add the entry.
        serverlist.removeAll(where: { $0.id == server.id })
        serverlist.append(CopypartyServer(
            // SAFETY: verified before this
            host: serverURL(from: hostname)!,
            // nil represents an empty password
            pass: password.isEmpty ? nil: password,
        ))
        logger.info("Edited server: \(serverURL(from: hostname)!.absoluteString)")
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
                        TextField("Server URL", text: $hostname, prompt: Text(server.host.absoluteString))
                            .labelsHidden()
                            .multilineTextAlignment(.trailing)
                            .autocorrectionDisabled()
                            .textContentType(.URL)
                    }
                    LabeledContent("Password") {
                        SecureField("Password", text: $password, prompt: Text("\(server.pass != nil ? "(Password set)" : "(Password not set)")"))
                            .labelsHidden()
                            .multilineTextAlignment(.trailing)
                            .autocorrectionDisabled()
                            .textContentType(.password)
                    }
                }
            }
            .navigationTitle(Text("Edit Server"))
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
