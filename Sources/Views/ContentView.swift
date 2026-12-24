import Defaults
import SwiftUI

struct ContentView: View {
    @State private var showingSettingsPopover = false
    @State private var showingAboutPopover = false
    @State private var showingAddServerPopover = false
    
    @Default(.serverlist) private var serverlist
    @State private var server: CopypartyServer? = nil
    
    var body: some View {
        NavigationSplitView {
            // TODO: this will grow into the main server browser.
            // then like 90% of the work we need to do should live
            // in the FileProvider, since this is just a UI for those
            // we should also begin to make use of the server interface
            // via detail: relatively early on.
            
            List(selection: $server) {
                ForEach(serverlist) { server in
                    ServerCardView(server: server)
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
        } detail: {
            EmptyView()
        }
    }
}

