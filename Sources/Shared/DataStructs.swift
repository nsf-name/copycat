import Defaults
import Foundation

// TODO: we should move some functions from AddServerView and EditServerView
// onto this struct, so it's easier to test statelessly and reduce duped code
struct CopypartyServer: Codable, Identifiable, Hashable, Defaults.Serializable {
    var id: UUID = UUID() // just to placate Identifiable
    var host: URL
    var pass: String?
}

// TODO: add more settings as they become relevant
struct CopycatSettings: Codable, Hashable, Defaults.Serializable {
    var verboseLogs: Bool = false
}
