import SwiftUI
// this file is for things that don't really belong anywhere else.

// an extension for methods not available on these earlier OS versions.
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

