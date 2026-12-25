import Defaults
import Foundation

struct CopypartyServer: Codable, Identifiable, Hashable, Defaults.Serializable {
    var id: UUID = UUID() // we don't care what this value is
    var host: URL
    var pass: String?
}

// TODO: add more settings as they become relevant
struct CopycatSettings: Codable, Hashable, Defaults.Serializable {
    var verboseLogs: Bool = false
}

