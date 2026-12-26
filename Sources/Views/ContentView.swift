import Defaults
import SwiftUI

struct ContentView: View {
    @State private var showingAddServerPopover = false
    @State private var showingSettingsPopover = false
    @State private var showingLogsPopover = false
    @State private var showingAboutPopover = false

    @Default(.serverlist) private var serverlist
    @State private var selection: CopypartyServer.ID?

    var body: some View {
        NavigationSplitView {
            ZStack { // stable view identity on swap to anchor .popover
                if serverlist.isEmpty {
                    ContentUnavailableView("Add a server to get started", systemImage: "folder.badge.plus")
                        .transition(.opacity.combined(with: .scale(scale: 0.95)))
                } else {
                    List($serverlist, selection: $selection) { server in
                        ServerCardView(server: server, onDelete: {
                            if let i = serverlist.firstIndex(where: { $0.id == server.id }) {
                                serverlist.remove(at: i)
                            }
                        })
                    }
                    .transition(.opacity)
                }
            }
            .animation(.smooth, value: serverlist.isEmpty)
            .popover(isPresented: $showingAddServerPopover) {
                AddServerView(isPresented: $showingAddServerPopover)
            }
            .popover(isPresented: $showingLogsPopover) {
                LogView(isPresented: $showingLogsPopover)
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
                    }
                }
                ToolbarItem(placement: .secondaryAction) {
                    Button { showingSettingsPopover = true } label: {
                        Label("Settings", systemImage: "gear")
                    }
                }
                ToolbarItem(placement: .secondaryAction) {
                    Button { showingLogsPopover = true } label: {
                        Label("Logs", systemImage: "printer.dotmatrix")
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
            if let i = serverlist.firstIndex(where: { $0.id == selection}) {
                ServerInfoView(server: $serverlist[i], onDelete: {
                    selection = nil
                    serverlist.remove(at: i)
                })
            } else {
                ContentUnavailableView("No server selected", systemImage: "folder.badge.questionmark")
            }
        }
    }
}
