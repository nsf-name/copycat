import Defaults
import SwiftUI

struct ContentView: View {
    @State private var showingSettingsPopover = false
    @State private var showingAboutPopover = false
    @State private var showingAddServerPopover = false
    
    @Default(.serverlist) private var serverlist
    @State private var selection: CopypartyServer.ID?
    
    var body: some View {
        NavigationSplitView {
            ZStack { // stable view identity on swap to anchor .popover
                if serverlist.isEmpty {
                    // TODO: animate transition to this when user deletes last server
                    ContentUnavailableView("Add a server to get started", systemImage: "folder.badge.plus")
                } else {
                    List(serverlist, selection: $selection) { server in
                        ServerCardView(server: server)
                    }
                }
            }
            .popover(isPresented: $showingAddServerPopover) {
                AddServerView(isPresented: $showingAddServerPopover)
            }
            .popover(isPresented: $showingSettingsPopover) {
                SettingsView(isPresented: $showingSettingsPopover)
            }
            .popover(isPresented: $showingAboutPopover) {
                AboutView(isPresented: $showingAboutPopover)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { showingAddServerPopover = true } label: {
                        Label("Add Server", systemImage: "externaldrive.badge.plus")
                        Label("Settings", systemImage: "gear")
                    }
                }
                ToolbarItem(placement: .secondaryAction) {
                    Button { showingSettingsPopover = true } label: {
                        Label("Settings", systemImage: "gear")
                    }
                }
                ToolbarItem(placement: .secondaryAction) {
                    Button { showingAboutPopover = true } label: {
                        Label("About", systemImage: "questionmark")
                    }
                }
            }
            .navigationTitle(Text("Copycat!"))
            .subtitleIfAvailable(Text("Server browser and editor"))
        } detail: {
            if let server = serverlist.first(where: { $0.id == selection }) {
                ServerInfoView(server: server)
            } else {
                ContentUnavailableView("No server selected", systemImage: "folder.badge.questionmark")
            }
        }
    }
}

