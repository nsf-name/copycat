import Defaults

extension Defaults.Keys {
    static var serverlist = Key<[CopypartyServer]>("serverlist", default: [])
    static var settings = Key<CopycatSettings>("settings", default: .init())
}
