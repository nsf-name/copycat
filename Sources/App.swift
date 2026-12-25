import Logging
import SwiftUI

extension EnvironmentValues {
    @Entry var logger = Logging.Logger(label: "com.nsf-name.Copycat")
}

@main struct CopycatApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
