import Defaults
import Foundation

struct CopypartyServer: Codable, Identifiable, Hashable, Defaults.Serializable {
    var id: UUID = UUID() // we don't care what this value is
    var host: URL
    var pass: String?
}

