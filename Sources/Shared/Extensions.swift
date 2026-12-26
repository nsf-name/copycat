import SwiftUI
import Logging
// this file is for extensions of other classes and other misc things.

// singleton declarations to prevent repeated reallocations
extension Logging.Logger {
    static let shared = Logging.Logger(label: "com.nsf-name.Copycat")
}
extension LogReader {
    static let shared = LogReader(dir: URL.applicationSupportDirectory.appending(path: "logs"))
}

// an extension for methods not available on these earlier OS versions
extension View {
    @ViewBuilder
    func subtitleIfAvailable(_ subtitle: Text) -> some View {
        if #available(iOS 26, macOS 11, *) {
            navigationSubtitle(subtitle)
        } else {
            self
        }
    }
}
