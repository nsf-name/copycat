import Defaults
import Foundation

struct CopycatConfig: Codable, Defaults.Serializable {
    var hostname: URL?
    var password: String?
}

