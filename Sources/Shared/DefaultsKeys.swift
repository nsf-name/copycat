import Defaults

extension Defaults.Keys {
    static var config = Key<CopycatConfig>("config", default: CopycatConfig(hostname: nil, password: nil)
    )
}


